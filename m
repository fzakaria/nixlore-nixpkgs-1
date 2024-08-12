From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] google-chrome: use `speechd` rather than `speechd-minimal`
Date: Mon, 12 Aug 2024 20:27:29 +0000
Message-ID: <334230.patch.8d283029bb16@nixpkgs.nixlore.dev>
In-Reply-To: <334230@nixpkgs.nixlore.dev>
References: <334230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334230/commits/8d283029bb166931a03a4537ba54d68ae4fd06ad
X-GitHub-Login: pspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index fd1a510cd5b2..f07862f83991 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -73,7 +73,7 @@
   libopus,
   libpng,
   snappy,
-  speechd-minimal,
+  speechd,
   ## Gentoo
   bzip2,
   libcap,
@@ -146,7 +146,7 @@ let
       pciutils
       pipewire
       snappy
-      speechd-minimal
+      speechd
       systemd
       util-linux
       wayland
