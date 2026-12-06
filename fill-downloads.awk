# Fills {{NAME}} in a page from the "downloads" file (NAME=value lines, written by Encore/tools/publish-downloads.sh),
# and {{CHECKSUMS}} from downloads-sha256.txt. Pages without placeholders pass through unchanged.
BEGIN {
  while ((getline l < "downloads") > 0) { sub(/\r$/, "", l); i = index(l, "="); if (i) v["{{" substr(l, 1, i - 1) "}}"] = substr(l, i + 1) }
  s = ""; while ((getline l < "downloads-sha256.txt") > 0) { sub(/\r$/, "", l); s = s (s == "" ? "" : "\n") l }
  v["{{CHECKSUMS}}"] = s
}
{ for (k in v) while ((p = index($0, k)) > 0) $0 = substr($0, 1, p - 1) v[k] substr($0, p + length(k)); print }
