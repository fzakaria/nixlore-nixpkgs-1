From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-progs.meta.mainProgram: init
Date: Mon, 12 May 2025 14:12:28 +0000
Message-ID: <406471.patch.0d27ead5672f@nixpkgs.nixlore.dev>
In-Reply-To: <406471@nixpkgs.nixlore.dev>
References: <406471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406471/commits/0d27ead5672f7c5ef2da735bf15266ef1c28a37b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fddf18a8fc616cf8f706ae58b95489ce87588faf)
---
 pkgs/by-name/bt/btrfs-progs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bt/btrfs-progs/package.nix b/pkgs/by-name/bt/btrfs-progs/package.nix
index 560d5f1cfcd3..a4ce7d4c9cb8 100644
--- a/pkgs/by-name/bt/btrfs-progs/package.nix
+++ b/pkgs/by-name/bt/btrfs-progs/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation rec {
     homepage = "https://btrfs.readthedocs.io/en/latest/";
     changelog = "https://github.com/kdave/btrfs-progs/raw/v${version}/CHANGES";
     license = licenses.gpl2Only;
+    mainProgram = "btrfs";
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
   };
