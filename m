From: "Brian Wong" <bwong@stalerice.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add missing dependencies
Date: Tue, 03 Dec 2024 21:55:30 +0000
Message-ID: <361572.patch.1930a6cb529d@nixpkgs.nixlore.dev>
In-Reply-To: <361572@nixpkgs.nixlore.dev>
References: <361572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361572/commits/1930a6cb529d3b5ed4f5565cae6fd7c35cc003b4
X-GitHub-Login: mentalblock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `iso-639` and `langdetect` modules.
---
 pkgs/by-name/op/open-webui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 3523f578d8d1..d2164ff8c261 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -92,9 +92,11 @@ python312.pkgs.buildPythonApplication rec {
     ftfy
     google-generativeai
     googleapis-common-protos
+    iso-639
     langchain
     langchain-chroma
     langchain-community
+    langdetect
     langfuse
     ldap3
     markdown
