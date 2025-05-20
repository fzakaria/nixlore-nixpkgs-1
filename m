From: "sjau" <github.com_2022.02.04_1643985031@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update to current version
Date: Tue, 20 May 2025 18:50:58 +0000
Message-ID: <409152.patch.f87d4c98cdb6@nixpkgs.nixlore.dev>
In-Reply-To: <409152@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152/commits/f87d4c98cdb6e0368854faa6ce1b47b4bb6e1663
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removing of snapshots moved to own script
- Added simple script to list dataset tracked with easysnap
---
 pkgs/by-name/ea/easysnap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
index 6d88b2c00f6d..b38435b441f4 100644
--- a/pkgs/by-name/ea/easysnap/package.nix
+++ b/pkgs/by-name/ea/easysnap/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "easysnap";
-  version = "unstable-2022-06-03";
+  version = "unstable-2025-05-20";
 
   src = fetchFromGitHub {
     owner = "sjau";
     repo = "easysnap";
-    rev = "5f961442315a6f7eb8ca5b705bd52fe1e6d7dc42";
-    sha256 = "sha256-jiKdpwuw0Oil0sxUr/3KJ6Nbfxh8DvBei0yy0nRM+Vs=";
+    rev = "f9b2b65e5469f295bdd9515d464ce709c969c95a";
+    sha256 = "sha256-+1zXypl3fcF2Y/VnLBz+T8Mf94Eu7bqnqoHEjIUpy+U=";
   };
 
   installPhase = ''
