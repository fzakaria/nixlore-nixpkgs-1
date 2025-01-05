From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] fixed typo
Date: Sun, 05 Jan 2025 14:47:17 +0000
Message-ID: <371146.patch.f91d4f465550@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/f91d4f465550e3e7623cf85a6d10308cdb0c676f
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/sm/smap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
index d4e8b99891f9..fc4af14a975c 100644
--- a/pkgs/by-name/sm/smap/package.nix
+++ b/pkgs/by-name/sm/smap/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
   ];
 
   meta = {
-    description = "A drop-in replacement for Nmap powered by shodan.io";
+    description = "Drop-in replacement for Nmap powered by shodan.io";
     homepage = "https://github.com/s0md3v/Smap";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ ];
