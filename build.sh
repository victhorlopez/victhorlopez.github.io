# Writes redirect.html in each address that the site had, in _site/. 404.html is for the others. old/ stays here as it was.
set -e
mkdir -p _site
cp -r robots.txt old _site/
for address in "" editor/ editor/about.html editor/materials.html editor/readme.html; do
    case "$address" in
        ""|*/) file="_site/${address}index.html" ;;
        *) file="_site/$address" ;;
    esac
    mkdir -p "$(dirname "$file")"
    sed "s#ADDRESS#$address#g" redirect.html > "$file"
done
sed 's#ADDRESS##g' redirect.html > _site/404.html
