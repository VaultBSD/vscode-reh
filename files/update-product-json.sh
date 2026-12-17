#!/bin/sh
set -eu

PATH=/bin:/usr/bin:${LOCALBASE:=/usr/local}/bin

WRKSRC=$1
PRODUCT_JSON=product.json

setpath() {
    json=$(jq --tab --arg value "${2}" "setpath(path(.${1}); \$value)" "${PRODUCT_JSON}")
    printf '%s\n' "${json}" > "${PRODUCT_JSON}"
}

setpath_json() {
    json=$(jq --tab --argjson value "${2}" "setpath(path(.${1}); \$value)" "${PRODUCT_JSON}")
    printf '%s\n' "${json}" > "${PRODUCT_JSON}"
}

cd "${WRKSRC}" || exit 1

mv -f "${PRODUCT_JSON}" "${PRODUCT_JSON}.bak"
printf '{}\n' > "${PRODUCT_JSON}"

setpath "checksumFailMoreInfoUrl"	"https://go.microsoft.com/fwlink/?LinkId=828886"
setpath "documentationUrl"		"https://go.microsoft.com/fwlink/?LinkID=533484"
setpath_json "extensionsGallery"	'{"serviceUrl": "https://marketplace.visualstudio.com/_apis/public/gallery", "itemUrl": "https://marketplace.visualstudio.com/items", "publisherUrl": "https://marketplace.visualstudio.com/publishers", "resourceUrlTemplate": "https://{publisher}.vscode-unpkg.net/{publisher}/{name}/{version}/{path}", "extensionUrlTemplate": "https://www.vscode-unpkg.net/_gallery/{publisher}/{name}/latest", "controlUrl": "https://main.vscode-cdn.net/extensions/marketplace.json", "nlsBaseUrl": "https://www.vscode-unpkg.net/_lp/"}'
setpath "introductoryVideosUrl"	"https://go.microsoft.com/fwlink/?linkid=832146"
setpath "keyboardShortcutsUrlLinux"	"https://go.microsoft.com/fwlink/?linkid=832144"
setpath_json "linkProtectionTrustedDomains"	'["https://marketplace.visualstudio.com", "https://*.vscode-unpkg.net"]'
setpath "quality"			"stable"
setpath "releaseNotesUrl"		"https://go.microsoft.com/fwlink/?LinkID=533483"
setpath "requestFeatureUrl"		"https://go.microsoft.com/fwlink/?LinkID=533482"
setpath "tipsAndTricksUrl"		"https://go.microsoft.com/fwlink/?linkid=852118"
setpath "twitterUrl"			"https://go.microsoft.com/fwlink/?LinkID=533687"
setpath_json "tunnelApplicationConfig"	'{}'

json=$(jq --tab --slurp '.[0] * .[1] * .[2]' "${PRODUCT_JSON}.bak" "${PRODUCT_JSON}" "${FILESDIR}/product.json.extensions")
printf '%s\n' "${json}" > "${PRODUCT_JSON}"
