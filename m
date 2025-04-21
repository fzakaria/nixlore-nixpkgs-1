From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtbloader: 1.2.2 -> 1.4.0
Date: Mon, 21 Apr 2025 21:47:28 +0000
Message-ID: <400658.patch.8e2dd77d1e7e@nixpkgs.nixlore.dev>
In-Reply-To: <400658@nixpkgs.nixlore.dev>
References: <400658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400658/commits/8e2dd77d1e7e7d049c492181b8644d9db995bbdd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TravMurav/dtbloader/compare/refs/tags/1.2.2...refs/tags/1.4.0

Changelog: https://github.com/TravMurav/dtbloader/releases/tag/1.4.0
---
 pkgs/by-name/dt/dtbloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
index 3ce3551137ac..8060a3da10de 100644
--- a/pkgs/by-name/dt/dtbloader/package.nix
+++ b/pkgs/by-name/dt/dtbloader/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtbloader";
-  version = "1.2.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "TravMurav";
     repo = "dtbloader";
     tag = finalAttrs.version;
-    hash = "sha256-5Efxi0cojhq9mqB5VMShXx/Sp4CE6Cvr1pcwnUm5zlo=";
+    hash = "sha256-qU7KB5oRd24rFN26kUhLYrG9VRakNuX8R0hWF0mVgvc=";
     fetchSubmodules = true;
   };
 
