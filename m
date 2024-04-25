From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove blank lines
Date: Thu, 25 Apr 2024 19:04:36 +0000
Message-ID: <306840.patch.ab981a13fb6b@nixpkgs.nixlore.dev>
In-Reply-To: <306840@nixpkgs.nixlore.dev>
References: <306840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306840/commits/ab981a13fb6b8c1aa0514e10713406b75d321c5c
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qu/quill-cpp/package.nix b/pkgs/by-name/qu/quill-cpp/package.nix
index 7c869488d6e9..b8eec2467d1c 100644
--- a/pkgs/by-name/qu/quill-cpp/package.nix
+++ b/pkgs/by-name/qu/quill-cpp/package.nix
@@ -28,4 +28,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
   };
 }
-
