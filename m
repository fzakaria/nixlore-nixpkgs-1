From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline: 0.8.1 -> 1.2.0
Date: Wed, 30 Apr 2025 13:32:32 +0000
Message-ID: <403054.patch.3be8817ef092@nixpkgs.nixlore.dev>
In-Reply-To: <403054@nixpkgs.nixlore.dev>
References: <403054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403054/commits/3be8817ef0928d210e903bdacb0729d2f0f3cb6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/par2cmdline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index dcc61de8a37e..260fd24a27b1 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "par2cmdline";
-  version = "0.8.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Parchive";
     repo = "par2cmdline";
     rev = "v${finalAttrs.version}";
-    sha256 = "11mx8q29cr0sryd11awab7y4mhqgbamb1ss77rffjj6in8pb4hdk";
+    sha256 = "sha256-KUOlklxwJkCZKO7T5gsN73Hwltojx1WOTeyx1C6tink=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
