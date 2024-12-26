From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-webui: cleanup dependencies
Date: Thu, 26 Dec 2024 20:46:42 +0000
Message-ID: <368411.patch.eda8f7b30a87@nixpkgs.nixlore.dev>
In-Reply-To: <368411@nixpkgs.nixlore.dev>
References: <368411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368411/commits/eda8f7b30a87e46a5a54eee9039529ec05edf889
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove `emoji`, it was fixed in https://github.com/NixOS/nixpkgs/pull/365635
---
 pkgs/by-name/op/open-webui/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index ba4d9fea1ce1..1469503ef14c 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -81,7 +81,6 @@ python312.pkgs.buildPythonApplication rec {
     docx2txt
     duckduckgo-search
     einops
-    emoji # This dependency is missing in upstream's pyproject.toml
     extract-msg
     fake-useragent
     fastapi
