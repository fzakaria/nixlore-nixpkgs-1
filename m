From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apfsprogs: enable `strictDeps`
Date: Wed, 07 Feb 2024 16:36:11 +0000
Message-ID: <287025.patch.970c020d19bd@nixpkgs.nixlore.dev>
In-Reply-To: <287025@nixpkgs.nixlore.dev>
References: <287025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287025/commits/970c020d19bd49866ca6e05ecda615ca73593c65
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0af35e11410df340828c9e7044c4bfd87ce8ba3)
---
 pkgs/by-name/ap/apfsprogs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apfsprogs/package.nix b/pkgs/by-name/ap/apfsprogs/package.nix
index 015bb0b88d1b..bcb31d16763e 100644
--- a/pkgs/by-name/ap/apfsprogs/package.nix
+++ b/pkgs/by-name/ap/apfsprogs/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation {
     apfs = nixosTests.apfs;
   };
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Experimental APFS tools for linux";
     homepage = "https://github.com/linux-apfs/apfsprogs";
