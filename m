From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firewalld: fix gui icons
Date: Sun, 13 Apr 2025 05:09:49 +0000
Message-ID: <398283.patch.4faf5399017b@nixpkgs.nixlore.dev>
In-Reply-To: <398283@nixpkgs.nixlore.dev>
References: <398283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398283/commits/4faf5399017be71ae82a429877772a7e1cc3c7aa
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 59c62cdfd2d8..7772c2c0fa71 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -15,6 +15,7 @@
   kdePackages,
   kmod,
   libnotify,
+  librsvg,
   libxml2,
   libxslt,
   networkmanager,
@@ -108,6 +109,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withGui [
       gtk3
       libnotify
+      librsvg
       qt6.qtbase
     ];
 
