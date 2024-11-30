From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hello: add chagne
Date: Sat, 30 Nov 2024 08:02:30 +0000
Message-ID: <360333.patch.efc9342fa6d3@nixpkgs.nixlore.dev>
In-Reply-To: <360333@nixpkgs.nixlore.dev>
References: <360333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360333/commits/efc9342fa6d30e6e1821bb4bad03f5e5a2f3bddc
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hello/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 0590131913f4..e1cbf4b1df8c 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Give hello some install checks for testing purpose.
   postInstallCheck = ''
     stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"
+    echo "I got changed"
   '';
 
   passthru.tests = {
