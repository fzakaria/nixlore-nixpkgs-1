From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: add riscv64-linux to meta.platforms
Date: Tue, 15 Apr 2025 11:09:52 +0000
Message-ID: <398838.patch.95374d0a8401@nixpkgs.nixlore.dev>
In-Reply-To: <398838@nixpkgs.nixlore.dev>
References: <398838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398838/commits/95374d0a8401ab07f3bfba7d2d4e6594812d2d59
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically this has been supported for a long time, but last time I
tried it didn't actually build.  Now it does.
---
 pkgs/by-name/cr/crosvm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index 5453a266f42e..afe24ac2b1a3 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -85,6 +85,7 @@ rustPlatform.buildRustPackage {
     license = licenses.bsd3;
     platforms = [
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-linux"
     ];
   };
