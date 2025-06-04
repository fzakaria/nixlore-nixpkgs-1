From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lillydap: 1.0.1 -> 1.0.0
Date: Wed, 04 Jun 2025 12:42:35 +0000
Message-ID: <413888.patch.873d595d5a13@nixpkgs.nixlore.dev>
In-Reply-To: <413888@nixpkgs.nixlore.dev>
References: <413888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413888/commits/873d595d5a134626a20a95de9b7843f6bfd25965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lillydap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lillydap/package.nix b/pkgs/by-name/li/lillydap/package.nix
index d095f3a4a8ca..d8546233dd30 100644
--- a/pkgs/by-name/li/lillydap/package.nix
+++ b/pkgs/by-name/li/lillydap/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lillydap";
-  version = "1.0.1";
+  version = "1.0.0";
 
   src = fetchFromGitLab {
     owner = "arpa2";
     repo = "lillydap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SQuvu1A9Iq/fKthfYyVQGWFuyHYnhIry/wvnwgdMKHY=";
+    hash = "sha256-Tu20jkz8UFa+oTuqZulDdmTeza3yH5U677lqY48J2Jo=";
   };
 
   strictDeps = true;
