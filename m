From: "Benjamin LeBrun" <17264415+bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixfmt fix
Date: Wed, 21 Aug 2024 04:14:18 +0000
Message-ID: <336246.patch.6cec86f11fa5@nixpkgs.nixlore.dev>
In-Reply-To: <336246@nixpkgs.nixlore.dev>
References: <336246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336246/commits/6cec86f11fa51578b2273f3b836ee10211637466
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 8b21242b4966..3761862295a1 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -22,7 +22,7 @@
   nss,
   pango,
   xorg,
-  writeScript
+  writeScript,
 }:
 let
   id = "203624820";
