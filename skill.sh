#!/usr/bin/env bash

# Local skill registry
declare -A SKILLS=(
  [taste-skill]="skills/taste-skill/SKILL.md"
  [gpt-taste]="skills/gpt-tasteskill/SKILL.md"
  [image-to-code-skill]="skills/image-to-code-skill/SKILL.md"
  [imagegen-frontend-web]="skills/imagegen-frontend-web/SKILL.md"
  [imagegen-frontend-mobile]="skills/imagegen-frontend-mobile/SKILL.md"
  [brandkit]="skills/brandkit/SKILL.md"
  [redesign-skill]="skills/redesign-skill/SKILL.md"
  [soft-skill]="skills/soft-skill/SKILL.md"
  [output-skill]="skills/output-skill/SKILL.md"
  [minimalist-skill]="skills/minimalist-skill/SKILL.md"
  [brutalist-skill]="skills/brutalist-skill/SKILL.md"
  [stitch-skill]="skills/stitch-skill/SKILL.md"
)

# 脚本所在的仓库根目录：无论从哪里 source 都能定位到 skills/。
# 用 BASH_SOURCE 而不是 $0，因为 source 引入时 $0 是调用方 shell 的名字。
_skill_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $# -eq 0 ]]; then
  echo "Usage: source ./skill.sh <skill-name>"
  echo "Available skills: ${!SKILLS[@]}"
  return 0 2>/dev/null || exit 0
fi

_skill_path="${SKILLS[$1]-}"

# 关联数组对未定义的键返回空串。原先直接 echo 会输出一个空行，
# 无法区分「技能名拼错」和「技能文件为空」，排查时容易误判。
if [[ -z "$_skill_path" ]]; then
  echo "Unknown skill: $1" >&2
  echo "Available skills: ${!SKILLS[@]}" >&2
  return 1 2>/dev/null || exit 1
fi

# 注册表登记了但文件缺失时也要说清楚，否则调用方会拿到一个不存在的路径。
if [[ ! -f "$_skill_root/$_skill_path" ]]; then
  echo "Skill file missing: $_skill_path" >&2
  return 1 2>/dev/null || exit 1
fi

echo "$_skill_path"
