From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: add sentencepiece
Date: Tue, 07 Jan 2025 23:39:50 +0000
Message-ID: <371955.patch.7e93c30e2c3c@nixpkgs.nixlore.dev>
In-Reply-To: <371955@nixpkgs.nixlore.dev>
References: <371955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371955/commits/7e93c30e2c3c756f68f94799ba01a1379ba11193
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sentencepiece was pulled-in by sentence-transformers but was remove
from sentence-transformers in their latest release
---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index cf76a0974036..ab7e37f8e375 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -160,6 +160,7 @@ python312.pkgs.buildPythonApplication rec {
       requests
       restrictedpython
       sentence-transformers
+      sentencepiece
       soundfile
       tiktoken
       transformers
