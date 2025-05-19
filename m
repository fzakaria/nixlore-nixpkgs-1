From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bottles-unwrapped: add `gamemode` to `propagatedBuildInputs`
Date: Mon, 19 May 2025 13:01:14 +0000
Message-ID: <408717.patch.80bdc3ecff22@nixpkgs.nixlore.dev>
In-Reply-To: <408717@nixpkgs.nixlore.dev>
References: <408717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408717/commits/80bdc3ecff22fee2f1de9dfcdb5f0e914d896ed5
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 006b8bc52ca2218f4dacebb8e281acc13dde15e3)
---
 pkgs/by-name/bo/bottles-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index eb74beb2f98e..04f2d5927435 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -20,6 +20,7 @@
   lsb-release,
   pciutils,
   procps,
+  gamemode,
   gamescope,
   mangohud,
   vkbasalt-cli,
@@ -103,6 +104,7 @@ python3Packages.buildPythonApplication rec {
       imagemagick
       vkbasalt-cli
 
+      gamemode
       gamescope
       mangohud
       vmtouch
