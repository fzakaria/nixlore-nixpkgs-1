From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quodlibet: pin python311
Date: Wed, 10 Jul 2024 07:37:59 +0000
Message-ID: <326051.patch.d69fcabbe4b8@nixpkgs.nixlore.dev>
In-Reply-To: <326051@nixpkgs.nixlore.dev>
References: <326051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326051/commits/d69fcabbe4b842f0028bc41fd361a6775df7f43c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4417e93bbcbe..58b60ca83d35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33640,6 +33640,7 @@ with pkgs;
     libappindicator-gtk3 = null;
     libmodplug = null;
     libsoup = libsoup_3;
+    python3 = python311;
   };
 
   quodlibet-without-gst-plugins = quodlibet.override {
