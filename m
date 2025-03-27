From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] overskride: remove todo comment
Date: Thu, 27 Mar 2025 16:14:21 +0000
Message-ID: <393766.patch.bc8fd1991bf5@nixpkgs.nixlore.dev>
In-Reply-To: <393766@nixpkgs.nixlore.dev>
References: <393766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393766/commits/bc8fd1991bf5166377428cc948725f949112a83f
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overskride/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ov/overskride/package.nix b/pkgs/by-name/ov/overskride/package.nix
index 7dab3ff5701f..560110010fd9 100644
--- a/pkgs/by-name/ov/overskride/package.nix
+++ b/pkgs/by-name/ov/overskride/package.nix
@@ -69,8 +69,6 @@ rustPlatform.buildRustPackage {
   '';
 
   # The "Validate appstream file" test fails.
-  # TODO: This appears to have been fixed upstream
-  # so checks should be enabled with the next version.
   doCheck = false;
 
   preFixup = ''
