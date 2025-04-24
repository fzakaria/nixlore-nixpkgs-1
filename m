From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1-psy: 2.3.0-B-unstable-2025-02-02 -> 3.0.2-unstable-2025-04-21
Date: Thu, 24 Apr 2025 09:57:38 +0000
Message-ID: <401379.patch.569d94a93fae@nixpkgs.nixlore.dev>
In-Reply-To: <401379@nixpkgs.nixlore.dev>
References: <401379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401379/commits/569d94a93fae44beac4d722cc1cd74320a0afa26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-psy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-psy/package.nix b/pkgs/by-name/sv/svt-av1-psy/package.nix
index 497ccadddd83..5899447165d2 100644
--- a/pkgs/by-name/sv/svt-av1-psy/package.nix
+++ b/pkgs/by-name/sv/svt-av1-psy/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1-psy";
-  version = "2.3.0-B-unstable-2025-02-02";
+  version = "3.0.2-unstable-2025-04-21";
 
   src = fetchFromGitHub {
     owner = "psy-ex";
     repo = "svt-av1-psy";
-    rev = "ec65071b65ee70078229182ce6e1d0f6a4aa1a47";
-    hash = "sha256-98u7J9tqrnc+MbryjWO2r9iuAy6QjJbbq0/o4xRLzhI=";
+    rev = "3745419c40267d294202b52f48f069aff56cdb78";
+    hash = "sha256-iAw2FiEsBGB4giWqzo1EJZok26WSlq7brq9kJubnkAQ=";
   };
 
   cmakeBuildType = "Release";
