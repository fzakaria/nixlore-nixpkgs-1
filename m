From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMFFull: debian-edk-src: 2024.05-1 -> 2025.02-8
Date: Mon, 02 Jun 2025 15:51:07 +0000
Message-ID: <413270.patch.6d53dfcd455d@nixpkgs.nixlore.dev>
In-Reply-To: <413270@nixpkgs.nixlore.dev>
References: <413270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413270/commits/6d53dfcd455d9f359d38785be6d024fae2999128
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains a patch required to build using Python 3.13, no other changes are relevant for our usage.
https://salsa.debian.org/qemu-team/edk2/-/commit/ba55ec3c5398be0d8184a47841d5c0010b20c599
---
 pkgs/applications/virtualization/OVMF/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
index bfb069f4e053..cd5c8796f172 100644
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ b/pkgs/applications/virtualization/OVMF/default.nix
@@ -96,8 +96,8 @@ let
       "debian/python"
       "debian/PkKek-1-*.pem"
     ];
-    rev = "refs/tags/debian/2024.05-1";
-    hash = "sha256-uAjXJaHOVh944ZxcA2IgCsrsncxuhc0JKlsXs0E03s0=";
+    rev = "refs/tags/debian/2025.02-8";
+    hash = "sha256-kAwfS8TBdN1PTm5kxTvqFuA9edBfBuMt6XmRWnFnolQ=";
   };
 
   buildPrefix = "Build/*/*";
