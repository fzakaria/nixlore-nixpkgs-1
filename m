From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add platforms
Date: Thu, 25 Apr 2024 19:04:35 +0000
Message-ID: <306840.patch.b21e1e7ae056@nixpkgs.nixlore.dev>
In-Reply-To: <306840@nixpkgs.nixlore.dev>
References: <306840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306840/commits/b21e1e7ae056e4fe8ec7fbe377f2c02c0e4e14c9
X-GitHub-Login: vaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/quill-cpp/package.nix b/pkgs/by-name/qu/quill-cpp/package.nix
index a95d850a2295..7c869488d6e9 100644
--- a/pkgs/by-name/qu/quill-cpp/package.nix
+++ b/pkgs/by-name/qu/quill-cpp/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/odygrd/quill";
     license = licenses.mit;
     maintainers = [ maintainers.vaci ];
+    platforms = platforms.all;
   };
 }
 
