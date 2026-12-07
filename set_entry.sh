#!/bin/zsh
# 사용법: ./set_entry.sh http://172.20.10.3:8000/play
# 초대장 입장 버튼 주소(ENTRY_URL)를 바꾸고 GitHub Pages에 다시 올린다. 반영까지 1~2분.
set -e
cd "$(dirname "$0")"
url="$1"
if [[ -z "$url" ]]; then
  echo "사용법: ./set_entry.sh <게임 서버 주소>   (빈 주소로 되돌리려면: ./set_entry.sh clear)"
  exit 1
fi
[[ "$url" == "clear" ]] && url=""
sed -i '' -E "s|ENTRY_URL: \".*\"|ENTRY_URL: \"${url}\"|" config.js
grep ENTRY_URL config.js
git add config.js
git commit -q -m "입장 주소 변경: ${url:-없음}" || { echo "바뀐 내용 없음"; exit 0; }
git push -q
echo "올렸어요. 1~2분 뒤 https://vical0920-coder.github.io/hunsplan-invite/ 에 반영됩니다."
