From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 2.0.29 -> 2.1.2
Date: Sat, 31 Aug 2024 10:12:23 +0000
Message-ID: <338590.patch.2b7b439e9f75@nixpkgs.nixlore.dev>
In-Reply-To: <338590@nixpkgs.nixlore.dev>
References: <338590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338590/commits/2b7b439e9f756f6fedb75ffa69cd890b089366dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vue-language-server/package-lock.json  | 258 +++++++++---------
 .../vu/vue-language-server/package.nix        |   6 +-
 2 files changed, 133 insertions(+), 131 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package-lock.json b/pkgs/by-name/vu/vue-language-server/package-lock.json
index 3ce33bea69f5..5dbabf868747 100644
--- a/pkgs/by-name/vu/vue-language-server/package-lock.json
+++ b/pkgs/by-name/vu/vue-language-server/package-lock.json
@@ -1,19 +1,20 @@
 {
 	"name": "@vue/language-server",
-	"version": "2.0.29",
+	"version": "2.1.2",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@vue/language-server",
-			"version": "2.0.29",
+			"version": "2.1.2",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.0-alpha.18",
-				"@volar/language-server": "~2.4.0-alpha.18",
-				"@vue/language-core": "2.0.29",
-				"@vue/language-service": "2.0.29",
-				"@vue/typescript-plugin": "2.0.29",
+				"@volar/language-core": "~2.4.1",
+				"@volar/language-server": "~2.4.1",
+				"@volar/test-utils": "~2.4.1",
+				"@vue/language-core": "2.1.2",
+				"@vue/language-service": "2.1.2",
+				"@vue/typescript-plugin": "2.1.2",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			},
@@ -38,11 +39,11 @@
 			}
 		},
 		"node_modules/@babel/parser": {
-			"version": "7.25.3",
-			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.25.3.tgz",
-			"integrity": "sha512-iLTJKDbJ4hMvFPgQwwsVoxtHyWpKKPBrxkANrSYewDPaPpT5py5yeVkgPIJ7XYXhndxJpaA3PyALSXQ7u8e/Dw==",
+			"version": "7.25.6",
+			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.25.6.tgz",
+			"integrity": "sha512-trGdfBdbD0l1ZPmcJ83eNxB9rbEax4ALFTF7fN386TMYbeCQbyme5cOEXQhbGXKebwGaB/J52w1mrklMcbgy6Q==",
 			"dependencies": {
-				"@babel/types": "^7.25.2"
+				"@babel/types": "^7.25.6"
 			},
 			"bin": {
 				"parser": "bin/babel-parser.js"
@@ -52,9 +53,9 @@
 			}
 		},
 		"node_modules/@babel/types": {
-			"version": "7.25.2",
-			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.25.2.tgz",
-			"integrity": "sha512-YTnYtra7W9e6/oAZEHj0bJehPRUlLH9/fbpT5LfB0NhQXyALCRkRs3zH9v07IYhkgpqX6Z78FnuccZr/l4Fs4Q==",
+			"version": "7.25.6",
+			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.25.6.tgz",
+			"integrity": "sha512-/l42B1qxpG6RdfYf343Uw1vmDjeNhneUXtzhojE7pDgfpEypmRhI6j1kr17XCVv4Cgl9HdAiQY2x0GwKm7rWCw==",
 			"dependencies": {
 				"@babel/helper-string-parser": "^7.24.8",
 				"@babel/helper-validator-identifier": "^7.24.7",
@@ -118,22 +119,21 @@
 			"integrity": "sha512-qqNS/YD0Nck5wtQLCPHAfGVgWbbGafxSPjNh0ekYPFSNNqnDH2kamnduzYly8IiADmeVx/MfAE1njMEjVeHTMA=="
 		},
 		"node_modules/@volar/language-core": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-JAYeJvYQQROmVRtSBIczaPjP3DX4QW1fOqW1Ebs0d3Y3EwSNRglz03dSv0Dm61dzd0Yx3WgTW3hndDnTQqgmyg==",
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.1.tgz",
+			"integrity": "sha512-9AKhC7Qn2mQYxj7Dz3bVxeOk7gGJladhWixUYKef/o0o7Bm4an+A3XvmcTHVqZ8stE6lBVH++g050tBtJ4TZPQ==",
 			"dependencies": {
-				"@volar/source-map": "2.4.0-alpha.18"
+				"@volar/source-map": "2.4.1"
 			}
 		},
 		"node_modules/@volar/language-server": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-dciHEE/R5kzI0bY71QfkoCVQ3cQI6g9MHfA4oIP6UhnJy0CdleUalWSygOXoD3Nq7Yk6wn2BRrb1PP5MsadY/Q==",
-			"dependencies": {
-				"@volar/language-core": "2.4.0-alpha.18",
-				"@volar/language-service": "2.4.0-alpha.18",
-				"@volar/snapshot-document": "2.4.0-alpha.18",
-				"@volar/typescript": "2.4.0-alpha.18",
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.1.tgz",
+			"integrity": "sha512-aVaUjuQEPFJZckNwziCqrmiirsVnV3LK9Kbl1Hq5C4G6RTyof2xSdYKwyL2Azv41DkgkW85lJ2F6zVX3cpQfzw==",
+			"dependencies": {
+				"@volar/language-core": "2.4.1",
+				"@volar/language-service": "2.4.1",
+				"@volar/typescript": "2.4.1",
 				"path-browserify": "^1.0.1",
 				"request-light": "^0.7.0",
 				"vscode-languageserver": "^9.0.1",
@@ -143,36 +143,38 @@
 			}
 		},
 		"node_modules/@volar/language-service": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-EuetrtbEtudi9buinWAG5U3Jam5dY27zXd/7GYnx542kBwanWOBM8i4DAQd0z7M11fOxXgybxPA933uaSyaOog==",
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.1.tgz",
+			"integrity": "sha512-Q3NVjZTAz0Vnco70Rgcryq2eDPWkFBdpzr84aYqOGvVC4SBjq1Wsx0d9NyA4seQHfHWwbZyzyviKRm+htyRlKg==",
 			"dependencies": {
-				"@volar/language-core": "2.4.0-alpha.18",
+				"@volar/language-core": "2.4.1",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
-		"node_modules/@volar/snapshot-document": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/snapshot-document/-/snapshot-document-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-JAeclEly/wnILhR4Pu9MpgBLInZJH49O1zoy8fU+pk5I+zpv7JIEby5z2UFAS60+sIDnxBdAGd7rZ5VibE70vg==",
+		"node_modules/@volar/source-map": {
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.1.tgz",
+			"integrity": "sha512-Xq6ep3OZg9xUqN90jEgB9ztX5SsTz1yiV8wiQbcYNjWkek+Ie3dc8l7AVt3EhDm9mSIR58oWczHkzM2H6HIsmQ=="
+		},
+		"node_modules/@volar/test-utils": {
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.1.tgz",
+			"integrity": "sha512-lKgNSIm62GITGlyh5aS6PLV8kDaJC3/l8/JxmQVJjUuPY060jckNftqPXwQQ7RwwVioDFa6KL+ffNOS2Pb76cw==",
 			"dependencies": {
-				"vscode-languageserver-protocol": "^3.17.5",
-				"vscode-languageserver-textdocument": "^1.0.11"
+				"@volar/language-core": "2.4.1",
+				"@volar/language-server": "2.4.1",
+				"vscode-languageserver-textdocument": "^1.0.11",
+				"vscode-uri": "^3.0.8"
 			}
 		},
-		"node_modules/@volar/source-map": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-MTeCV9MUwwsH0sNFiZwKtFrrVZUK6p8ioZs3xFzHc2cvDXHWlYN3bChdQtwKX+FY2HG6H3CfAu1pKijolzIQ8g=="
-		},
 		"node_modules/@volar/typescript": {
-			"version": "2.4.0-alpha.18",
-			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.0-alpha.18.tgz",
-			"integrity": "sha512-sXh5Y8sqGUkgxpMWUGvRXggxYHAVxg0Pa1C42lQZuPDrW6vHJPR0VCK8Sr7WJsAW530HuNQT/ZIskmXtxjybMQ==",
+			"version": "2.4.1",
+			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.1.tgz",
+			"integrity": "sha512-UoRzC0PXcwajFQTu8XxKSYNsWNBtVja6Y9gC8eLv7kYm+UEKJCcZ8g7dialsOYA0HKs3Vpg57MeCsawFLC6m9Q==",
 			"dependencies": {
-				"@volar/language-core": "2.4.0-alpha.18",
+				"@volar/language-core": "2.4.1",
 				"path-browserify": "^1.0.1",
 				"vscode-uri": "^3.0.8"
 			}
@@ -200,24 +202,24 @@
 			"integrity": "sha512-KYSIHVmslkaCDyw013pphY+d7x1qV8IZupYfeIfzNA+nsaWHbn5uPuQRvdRFsa9zFzGeudPuoGoZ1Op4jrJXIQ=="
 		},
 		"node_modules/@vue/compiler-core": {
-			"version": "3.4.35",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.4.35.tgz",
-			"integrity": "sha512-gKp0zGoLnMYtw4uS/SJRRO7rsVggLjvot3mcctlMXunYNsX+aRJDqqw/lV5/gHK91nvaAAlWFgdVl020AW1Prg==",
+			"version": "3.4.38",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.4.38.tgz",
+			"integrity": "sha512-8IQOTCWnLFqfHzOGm9+P8OPSEDukgg3Huc92qSG49if/xI2SAwLHQO2qaPQbjCWPBcQoO1WYfXfTACUrWV3c5A==",
 			"dependencies": {
 				"@babel/parser": "^7.24.7",
-				"@vue/shared": "3.4.35",
+				"@vue/shared": "3.4.38",
 				"entities": "^4.5.0",
 				"estree-walker": "^2.0.2",
 				"source-map-js": "^1.2.0"
 			}
 		},
 		"node_modules/@vue/compiler-dom": {
-			"version": "3.4.35",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.4.35.tgz",
-			"integrity": "sha512-pWIZRL76/oE/VMhdv/ovZfmuooEni6JPG1BFe7oLk5DZRo/ImydXijoZl/4kh2406boRQ7lxTYzbZEEXEhj9NQ==",
+			"version": "3.4.38",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.4.38.tgz",
+			"integrity": "sha512-Osc/c7ABsHXTsETLgykcOwIxFktHfGSUDkb05V61rocEfsFDcjDLH/IHJSNJP+/Sv9KeN2Lx1V6McZzlSb9EhQ==",
 			"dependencies": {
-				"@vue/compiler-core": "3.4.35",
-				"@vue/shared": "3.4.35"
+				"@vue/compiler-core": "3.4.38",
+				"@vue/shared": "3.4.38"
 			}
 		},
 		"node_modules/@vue/compiler-vue2": {
@@ -230,11 +232,11 @@
 			}
 		},
 		"node_modules/@vue/language-core": {
-			"version": "2.0.29",
-			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.0.29.tgz",
-			"integrity": "sha512-o2qz9JPjhdoVj8D2+9bDXbaI4q2uZTHQA/dbyZT4Bj1FR9viZxDJnLcKVHfxdn6wsOzRgpqIzJEEmSSvgMvDTQ==",
+			"version": "2.1.2",
+			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.1.2.tgz",
+			"integrity": "sha512-tt2J7C+l0J/T5PaLhJ0jvCCi0JNwu3e8azWTYxW3jmAW5B/dac0g5UxmI7l59CQgCGFotqUqI3tXjfZgoWNtog==",
 			"dependencies": {
-				"@volar/language-core": "~2.4.0-alpha.18",
+				"@volar/language-core": "~2.4.1",
 				"@vue/compiler-dom": "^3.4.0",
 				"@vue/compiler-vue2": "^2.7.16",
 				"@vue/shared": "^3.4.0",
@@ -253,44 +255,44 @@
 			}
 		},
 		"node_modules/@vue/language-service": {
-			"version": "2.0.29",
-			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.0.29.tgz",
-			"integrity": "sha512-lY54t7KNp1WKXfYccTj9PizwE8zrswTZbYzYdLyoeLyLwcO/JlkMssTrt1G+64TLBwBptvV9PwvNw5Bp2YxJHg==",
+			"version": "2.1.2",
+			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.1.2.tgz",
+			"integrity": "sha512-jCSPnMXYtBTa3Tba9xZqsXkYZHPVIjY2H6K6yj9BKcO1PwXzMLTZLJRECzRbQIlJY4vHj+b69AJkxNGuJJtkAw==",
 			"dependencies": {
-				"@volar/language-core": "~2.4.0-alpha.18",
-				"@volar/language-service": "~2.4.0-alpha.18",
-				"@volar/typescript": "~2.4.0-alpha.18",
+				"@volar/language-core": "~2.4.1",
+				"@volar/language-service": "~2.4.1",
+				"@volar/typescript": "~2.4.1",
 				"@vue/compiler-dom": "^3.4.0",
-				"@vue/language-core": "2.0.29",
+				"@vue/language-core": "2.1.2",
 				"@vue/shared": "^3.4.0",
-				"@vue/typescript-plugin": "2.0.29",
+				"@vue/typescript-plugin": "2.1.2",
 				"computeds": "^0.0.1",
 				"path-browserify": "^1.0.1",
-				"volar-service-css": "0.0.59",
-				"volar-service-emmet": "0.0.59",
-				"volar-service-html": "0.0.59",
-				"volar-service-json": "0.0.59",
-				"volar-service-pug": "0.0.59",
-				"volar-service-pug-beautify": "0.0.59",
-				"volar-service-typescript": "0.0.59",
-				"volar-service-typescript-twoslash-queries": "0.0.59",
+				"volar-service-css": "0.0.62",
+				"volar-service-emmet": "0.0.62",
+				"volar-service-html": "0.0.62",
+				"volar-service-json": "0.0.62",
+				"volar-service-pug": "0.0.62",
+				"volar-service-pug-beautify": "0.0.62",
+				"volar-service-typescript": "0.0.62",
+				"volar-service-typescript-twoslash-queries": "0.0.62",
 				"vscode-html-languageservice": "^5.2.0",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@vue/shared": {
-			"version": "3.4.35",
-			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.4.35.tgz",
-			"integrity": "sha512-hvuhBYYDe+b1G8KHxsQ0diDqDMA8D9laxWZhNAjE83VZb5UDaXl9Xnz7cGdDSyiHM90qqI/CyGMcpBpiDy6VVQ=="
+			"version": "3.4.38",
+			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.4.38.tgz",
+			"integrity": "sha512-q0xCiLkuWWQLzVrecPb0RMsNWyxICOjPrcrwxTUEHb1fsnvni4dcuyG7RT/Ie7VPTvnjzIaWzRMUBsrqNj/hhw=="
 		},
 		"node_modules/@vue/typescript-plugin": {
-			"version": "2.0.29",
-			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.0.29.tgz",
-			"integrity": "sha512-cO/cP467bGONkm/imEVvcRg77/VmoWpLyO94jSwLAt8QV0X9l414SwsRdsae+wGMPV+6k7rweer0SP16A0HYdw==",
+			"version": "2.1.2",
+			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.1.2.tgz",
+			"integrity": "sha512-F96IB5biZJQ7QckSts62VtKy6YY3FnZTlhkph0p8MyJnngcmQpOI8HwgigIiQcOI0uC6L2TqBdrFHOpG2SMn3Q==",
 			"dependencies": {
-				"@volar/typescript": "~2.4.0-alpha.18",
-				"@vue/language-core": "2.0.29",
+				"@volar/typescript": "~2.4.1",
+				"@vue/language-core": "2.1.2",
 				"@vue/shared": "^3.4.0"
 			}
 		},
@@ -670,16 +672,16 @@
 			}
 		},
 		"node_modules/volar-service-css": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-css/-/volar-service-css-0.0.59.tgz",
-			"integrity": "sha512-gLNjJnECbalPvQB7qeJjhkDN8sR5M3ItbVYjnyio61aHaWptIiXm/HfDahcQ2ApwmvWidkMWWegjGq5L0BENDA==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-css/-/volar-service-css-0.0.62.tgz",
+			"integrity": "sha512-JwNyKsH3F8PuzZYuqPf+2e+4CTU8YoyUHEHVnoXNlrLe7wy9U3biomZ56llN69Ris7TTy/+DEX41yVxQpM4qvg==",
 			"dependencies": {
 				"vscode-css-languageservice": "^6.3.0",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -688,9 +690,9 @@
 			}
 		},
 		"node_modules/volar-service-emmet": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-emmet/-/volar-service-emmet-0.0.59.tgz",
-			"integrity": "sha512-6EynHcuMwMBETpK29TbZvIMmvzdVG+Tkokk9VWfZeI+SwDptk2tgdhEqiXXvIkqYNgbuu73Itp66lpH76cAU+Q==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-emmet/-/volar-service-emmet-0.0.62.tgz",
+			"integrity": "sha512-U4dxWDBWz7Pi4plpbXf4J4Z/ss6kBO3TYrACxWNsE29abu75QzVS0paxDDhI6bhqpbDFXlpsDhZ9aXVFpnfGRQ==",
 			"dependencies": {
 				"@emmetio/css-parser": "^0.4.0",
 				"@emmetio/html-matcher": "^1.3.0",
@@ -698,7 +700,7 @@
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -707,16 +709,16 @@
 			}
 		},
 		"node_modules/volar-service-html": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-html/-/volar-service-html-0.0.59.tgz",
-			"integrity": "sha512-hEXOsYpILDlITZxnqRLV9OepVWD63GZBsyjMxszwdzlxvGZjzbGcBBinJGGJRwFIV8djdJwnt91bkdg1V5tj6Q==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-html/-/volar-service-html-0.0.62.tgz",
+			"integrity": "sha512-Zw01aJsZRh4GTGUjveyfEzEqpULQUdQH79KNEiKVYHZyuGtdBRYCHlrus1sueSNMxwwkuF5WnOHfvBzafs8yyQ==",
 			"dependencies": {
 				"vscode-html-languageservice": "^5.3.0",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -725,15 +727,15 @@
 			}
 		},
 		"node_modules/volar-service-json": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-json/-/volar-service-json-0.0.59.tgz",
-			"integrity": "sha512-LfDOQhCvUpDBjA6CP9EogO0dn1yEFbInvV3Yk4OsEdyxwWUEYPLVjDacPlVUYcjCIKQN6NcTOWbVwpg4vYjw6A==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-json/-/volar-service-json-0.0.62.tgz",
+			"integrity": "sha512-Ot+jP+/LzKcaGF7nzrn+gwpzAleb4ej5buO05M8KxfwfODte7o1blARKRoJ3Nv7ls0DBM38Dd5vjzvA9c/9Jtg==",
 			"dependencies": {
 				"vscode-json-languageservice": "^5.4.0",
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -742,28 +744,28 @@
 			}
 		},
 		"node_modules/volar-service-pug": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-pug/-/volar-service-pug-0.0.59.tgz",
-			"integrity": "sha512-kmch7yoqeGNlJuDzpw/YL2b89ilzBmWDd0lJbpG412/RXc3PJVA4usUK+SQHdVoF+qi5IcZL6IDxlvRiIrDgWg==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-pug/-/volar-service-pug-0.0.62.tgz",
+			"integrity": "sha512-C0/O8uGnRfijWKE0zFXxJ/o7BbLebzretsEaiMkvBDIxm5oe7HRDzQr6CgknV/WVgiohZ74v+0CwBPl2YmcPUQ==",
 			"dependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12",
+				"@volar/language-service": "~2.4.0",
 				"muggle-string": "^0.4.1",
 				"pug-lexer": "^5.0.1",
 				"pug-parser": "^6.0.0",
-				"volar-service-html": "0.0.59",
+				"volar-service-html": "0.0.62",
 				"vscode-html-languageservice": "^5.3.0",
 				"vscode-languageserver-textdocument": "^1.0.11"
 			}
 		},
 		"node_modules/volar-service-pug-beautify": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-pug-beautify/-/volar-service-pug-beautify-0.0.59.tgz",
-			"integrity": "sha512-SCLWHpBdgvWww3a9Vp8FX80ookozhnHx10gkKBTYW4wp7/rzEoVAPSyO7JKBwTdXmdKQv7YXfxLMVUGv0sYUKg==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-pug-beautify/-/volar-service-pug-beautify-0.0.62.tgz",
+			"integrity": "sha512-dAFNuNEwTnnVthYoNJhoStwhf/PojzglwCrdhOb2nBegTG3xXMWRFmQzb0JfIlt2wq2wfUq5j+JJswgSD3KluQ==",
 			"dependencies": {
 				"@johnsoncodehk/pug-beautify": "^0.2.2"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -772,9 +774,9 @@
 			}
 		},
 		"node_modules/volar-service-typescript": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-typescript/-/volar-service-typescript-0.0.59.tgz",
-			"integrity": "sha512-VCOpfiu+lUo5lapWLB5L5vmQGtwzmNWn5MueV915eku7blpphmE+Z7hCNcL1NApn7AetXWhiblv8ZhmUx/dGIA==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-typescript/-/volar-service-typescript-0.0.62.tgz",
+			"integrity": "sha512-p7MPi71q7KOsH0eAbZwPBiKPp9B2+qrdHAd6VY5oTo9BUXatsOAdakTm9Yf0DUj6uWBAaOT01BSeVOPwucMV1g==",
 			"dependencies": {
 				"path-browserify": "^1.0.1",
 				"semver": "^7.6.2",
@@ -784,7 +786,7 @@
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -793,14 +795,14 @@
 			}
 		},
 		"node_modules/volar-service-typescript-twoslash-queries": {
-			"version": "0.0.59",
-			"resolved": "https://registry.npmjs.org/volar-service-typescript-twoslash-queries/-/volar-service-typescript-twoslash-queries-0.0.59.tgz",
-			"integrity": "sha512-skm8e6yhCIkqLwJB6S9MqT5lO9LNFuMD3dYxKpmOZs1CKbXmCZZTmLfEaD5VkJae1xdleEDZFFTHl2O5HLjOGQ==",
+			"version": "0.0.62",
+			"resolved": "https://registry.npmjs.org/volar-service-typescript-twoslash-queries/-/volar-service-typescript-twoslash-queries-0.0.62.tgz",
+			"integrity": "sha512-KxFt4zydyJYYI0kFAcWPTh4u0Ha36TASPZkAnNY784GtgajerUqM80nX/W1d0wVhmcOFfAxkVsf/Ed+tiYU7ng==",
 			"dependencies": {
 				"vscode-uri": "^3.0.8"
 			},
 			"peerDependencies": {
-				"@volar/language-service": "~2.4.0-alpha.12"
+				"@volar/language-service": "~2.4.0"
 			},
 			"peerDependenciesMeta": {
 				"@volar/language-service": {
@@ -809,35 +811,35 @@
 			}
 		},
 		"node_modules/vscode-css-languageservice": {
-			"version": "6.3.0",
-			"resolved": "https://registry.npmjs.org/vscode-css-languageservice/-/vscode-css-languageservice-6.3.0.tgz",
-			"integrity": "sha512-nU92imtkgzpCL0xikrIb8WvedV553F2BENzgz23wFuok/HLN5BeQmroMy26pUwFxV2eV8oNRmYCUv8iO7kSMhw==",
+			"version": "6.3.1",
+			"resolved": "https://registry.npmjs.org/vscode-css-languageservice/-/vscode-css-languageservice-6.3.1.tgz",
+			"integrity": "sha512-1BzTBuJfwMc3A0uX4JBdJgoxp74cjj4q2mDJdp49yD/GuAq4X0k5WtK6fNcMYr+FfJ9nqgR6lpfCSZDkARJ5qQ==",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
-				"vscode-languageserver-textdocument": "^1.0.11",
+				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "3.17.5",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/vscode-html-languageservice": {
-			"version": "5.3.0",
-			"resolved": "https://registry.npmjs.org/vscode-html-languageservice/-/vscode-html-languageservice-5.3.0.tgz",
-			"integrity": "sha512-C4Z3KsP5Ih+fjHpiBc5jxmvCl+4iEwvXegIrzu2F5pktbWvQaBT3YkVPk8N+QlSSMk8oCG6PKtZ/Sq2YHb5e8g==",
+			"version": "5.3.1",
+			"resolved": "https://registry.npmjs.org/vscode-html-languageservice/-/vscode-html-languageservice-5.3.1.tgz",
+			"integrity": "sha512-ysUh4hFeW/WOWz/TO9gm08xigiSsV/FOAZ+DolgJfeLftna54YdmZ4A+lIn46RbdO3/Qv5QHTn1ZGqmrXQhZyA==",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
-				"vscode-languageserver-textdocument": "^1.0.11",
+				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/vscode-json-languageservice": {
-			"version": "5.4.0",
-			"resolved": "https://registry.npmjs.org/vscode-json-languageservice/-/vscode-json-languageservice-5.4.0.tgz",
-			"integrity": "sha512-NCkkCr63OHVkE4lcb0xlUAaix6vE5gHQW4NrswbLEh3ArXj81lrGuFTsGEYEUXlNHdnc53vWPcjeSy/nMTrfXg==",
+			"version": "5.4.1",
+			"resolved": "https://registry.npmjs.org/vscode-json-languageservice/-/vscode-json-languageservice-5.4.1.tgz",
+			"integrity": "sha512-5czFGNyVPxz3ZJYl8R3a3SuIj5gjhmGF4Wv05MRPvD4DEnHK6b8km4VbNMJNHBlTCh7A0aHzUbPVzo+0C18mCA==",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
-				"jsonc-parser": "^3.3.0",
-				"vscode-languageserver-textdocument": "^1.0.11",
+				"jsonc-parser": "^3.3.1",
+				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			}
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 584bc15c7a31..8a0b8d28e648 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "vue-language-server";
-  version = "2.0.29";
+  version = "2.1.2";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@vue/language-server/-/language-server-${version}.tgz";
-    hash = "sha256-8NUtwBXVktsuNl9CBoInvbuM0GlO0UfIfGTQBsNATAo=";
+    hash = "sha256-dCCFkNumN25dHVgrdj2FwycYEq5pEY7Vr/kq78/AWQE=";
   };
 
-  npmDepsHash = "sha256-0CLH8iUcaUeTL5lYXK/FKoAXgROMO3/owwVRy8EhWj8=";
+  npmDepsHash = "sha256-648jkCxseRaDj7Zix/5zd+3r+qsV+VbYvDOn0nagHEY=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
