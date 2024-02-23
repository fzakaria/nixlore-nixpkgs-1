From: "Left4haxx" <125624722+Left4haxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated the version variable in default.nix
Date: Fri, 23 Feb 2024 03:58:52 +0000
Message-ID: <290750.patch.e8a4007242c8@nixpkgs.nixlore.dev>
In-Reply-To: <290750@nixpkgs.nixlore.dev>
References: <290750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290750/commits/e8a4007242c82e27409a96c0a6ed683aab2ac561
X-GitHub-Login: Left4haxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ollama/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
index 30be00d72a15..0096c9910da9 100644
--- a/pkgs/tools/misc/ollama/default.nix
+++ b/pkgs/tools/misc/ollama/default.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
   pname = "ollama";
-  version = "0.1.7";
+  version = "0.1.26";
 
   src = fetchFromGitHub {
     owner = "jmorganca";
