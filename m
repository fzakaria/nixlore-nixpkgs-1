From: "Adam Mitha" <amitha@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debootstrap: add zstd to debootstrap's binPath
Date: Thu, 06 Mar 2025 02:25:56 +0000
Message-ID: <387473.patch.a16fc600aaeb@nixpkgs.nixlore.dev>
In-Reply-To: <387473@nixpkgs.nixlore.dev>
References: <387473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387473/commits/a16fc600aaeb5951165c4e8edf3867422fe0cf0b
X-GitHub-Login: adammitha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debootstrap/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/debootstrap/package.nix b/pkgs/by-name/de/debootstrap/package.nix
index b784f5980be4..ea3ec3fbb439 100644
--- a/pkgs/by-name/de/debootstrap/package.nix
+++ b/pkgs/by-name/de/debootstrap/package.nix
@@ -16,6 +16,7 @@
   gnused,
   gzip,
   xz,
+  zstd,
   makeWrapper,
   nix-update-script,
   testers,
@@ -40,6 +41,7 @@ let
     util-linux
     wget
     xz
+    zstd
   ];
 in
 stdenv.mkDerivation rec {
