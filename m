From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samrewritten: 202008-unstable-2025-01-09 -> 202008-unstable-2025-03-11
Date: Wed, 19 Mar 2025 06:12:48 +0000
Message-ID: <391193.patch.5e8defe22b9f@nixpkgs.nixlore.dev>
In-Reply-To: <391193@nixpkgs.nixlore.dev>
References: <391193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391193/commits/5e8defe22b9fd0982d8b46cad9ca2a5ae99fba89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 978f6a973137..ebec8ce6973c 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -12,14 +12,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "samrewritten";
-  version = "202008-unstable-2025-01-09";
+  version = "202008-unstable-2025-03-11";
 
   src = fetchFromGitHub {
     owner = "PaulCombal";
     repo = "SamRewritten";
     # The latest release is too old, use latest commit instead
-    rev = "b18a009c20eb90e2edffb6ee6d5290c86c860e03";
-    hash = "sha256-qwasSxNc4hJDadGTUOxzumJ4lZcHQ4Aa8W8jIJAvTt4=";
+    rev = "cac0291f3e4465135f5cf7d5b99fdb005fb23ade";
+    hash = "sha256-+f/j2q1lJ3yp3/BBgnK9kS4P3ULQ5onQPAcUV12LYnI=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
