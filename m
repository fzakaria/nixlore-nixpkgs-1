From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.bitbake-vim: 2.10.4 -> 2.0.26
Date: Sun, 27 Apr 2025 08:56:33 +0000
Message-ID: <402235.patch.af420de647d0@nixpkgs.nixlore.dev>
In-Reply-To: <402235@nixpkgs.nixlore.dev>
References: <402235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402235/commits/af420de647d0364b37c8897f1ae7df0006ed7e4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/bitbake-vim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
index fc811bb0ff8a..54ac4f0ed16b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/bitbake-vim/default.nix
@@ -5,13 +5,13 @@
 }:
 vimUtils.buildVimPlugin rec {
   pname = "bitbake-vim";
-  version = "2.10.4";
+  version = "2.0.26";
 
   src = fetchFromGitHub {
     owner = "openembedded";
     repo = "bitbake";
     tag = version;
-    hash = "sha256-gdxPnRhd4Hj1PWgCU5A/+639ndJXlkdArOBZt6eiZWA=";
+    hash = "sha256-Er6zWDhqIYCWTjAQbfliKpFzoYampcrSZGuXcN9C/rk=";
   };
 
   sourceRoot = "source/contrib/vim";
