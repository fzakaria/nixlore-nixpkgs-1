From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nray: limit platform support
Date: Wed, 22 May 2024 08:34:06 +0000
Message-ID: <313600.patch.7daf6faa8a9f@nixpkgs.nixlore.dev>
In-Reply-To: <313600@nixpkgs.nixlore.dev>
References: <313600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313600/commits/7daf6faa8a9fa8d1716225e17ebdc118aed9a267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nray/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nr/nray/package.nix b/pkgs/by-name/nr/nray/package.nix
index 1641e1c4df87..bfbe6d969ba3 100644
--- a/pkgs/by-name/nr/nray/package.nix
+++ b/pkgs/by-name/nr/nray/package.nix
@@ -33,5 +33,6 @@ buildGoModule rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "nray";
+    platforms = platforms.linux;
   };
 }
