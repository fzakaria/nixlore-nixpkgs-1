From: "satoqz" <mail@satoqz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-system-clipboard: 0.7.0 -> 0.8.0
Date: Wed, 09 Oct 2024 14:02:14 +0000
Message-ID: <347495.patch.696b12cff44e@nixpkgs.nixlore.dev>
In-Reply-To: <347495@nixpkgs.nixlore.dev>
References: <347495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347495/commits/696b12cff44e40fee0b39d32a46bb075d0194a8a
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-system-clipboard/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-system-clipboard/default.nix b/pkgs/shells/zsh/zsh-system-clipboard/default.nix
index 10853b4dc0f1..3cfe47e77f70 100644
--- a/pkgs/shells/zsh/zsh-system-clipboard/default.nix
+++ b/pkgs/shells/zsh/zsh-system-clipboard/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zsh-system-clipboard";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "kutsan";
     repo = "zsh-system-clipboard";
     rev = "v${version}";
-    sha256 = "09lqav1mz5zajklr3xa0iaivhpykv3azkjb7yj9wyp0hq3vymp8i";
+    hash = "sha256-VWTEJGudlQlNwLOUfpo0fvh0MyA2DqV+aieNPx/WzSI=";
   };
 
   strictDeps = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/kutsan/zsh-system-clipboard";
     description = "Plugin that adds key bindings support for ZLE (Zsh Line Editor) clipboard operations for vi emulation keymaps";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ _0qq ];
+    maintainers = with maintainers; [ _0qq satoqz ];
     platforms = platforms.all;
   };
 }
