FROM node:22-bookworm
WORKDIR /app
ADD https://raw.githubusercontent.com/supabase/cli/6c351ef5ee28fe98afa1cab7e5021959ebb7efb1/apps/cli/src/command-internal/supabase-ca-templates/prod-ca-2021.ts /tmp/ca1
ADD https://raw.githubusercontent.com/supabase/cli/6c351ef5ee28fe98afa1cab7e5021959ebb7efb1/apps/cli/src/command-internal/supabase-ca-templates/prod-ca-2025.ts /tmp/ca2
RUN sed -n '/BEGIN CERT/,/END CERT/p' /tmp/ca1 /tmp/ca2 | sed 's/^export default `//' > /app/supabase-ca.crt
COPY fischerchess.zip .
RUN unzip -q fischerchess.zip
WORKDIR /app/fc
RUN npm install --omit=dev
ENV NODE_ENV=production PORT=3000
EXPOSE 3000
CMD npm start 2>&1 | tee /tmp/log; grep -E "^error|Error:|code:|severity:" /tmp/log
