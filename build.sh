# Writes redirect.html in each address that the site had, in _site/. 404.html is for the others.
set -e
mkdir -p _site
cp robots.txt _site/
for address in "" editor/ editor/about.html editor/materials.html editor/readme.html old/editor/; do
    case "$address" in
        ""|*/) file="_site/${address}index.html" ;;
        *) file="_site/$address" ;;
    esac
    mkdir -p "$(dirname "$file")"
    sed "s#ADDRESS#$address#g" redirect.html > "$file"
done
sed 's#ADDRESS##g' redirect.html > _site/404.html
