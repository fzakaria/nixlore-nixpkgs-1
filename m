From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kdePackages: remove unused argument
Date: Thu, 09 Jan 2025 15:01:21 +0000
Message-ID: <372400.patch.938aca61101b@nixpkgs.nixlore.dev>
In-Reply-To: <372400@nixpkgs.nixlore.dev>
References: <372400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372400/commits/938aca61101b98999660336c570469a22198c2c8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f6d88446c682..b41499b042ee 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -5,7 +5,6 @@
   fetchurl,
   libsForQt5,
   qt6Packages,
-  stdenv,
   cmark,
   gpgme,
   taglib,
