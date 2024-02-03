From: "Rafael Kitover" <rkitover@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latte-dock: unstable-2023-03-31 -> unstable-2024-01-31
Date: Sat, 03 Feb 2024 17:54:55 +0000
Message-ID: <286116.patch.110df92da301@nixpkgs.nixlore.dev>
In-Reply-To: <286116@nixpkgs.nixlore.dev>
References: <286116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286116/commits/110df92da3015d14cf303419e524afd21df94d2d
X-GitHub-Login: rkitover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update latte-dock, the KDE Plasma dock utility to the commit from
2024-01-31.

Signed-off-by: Rafael Kitover <rkitover@gmail.com>
---
 pkgs/applications/misc/latte-dock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
index 6562cd7b4a29..f61ea5320af1 100644
--- a/pkgs/applications/misc/latte-dock/default.nix
+++ b/pkgs/applications/misc/latte-dock/default.nix
@@ -4,14 +4,14 @@
 
 mkDerivation rec {
   pname = "latte-dock";
-  version = "unstable-2023-03-31";
+  version = "unstable-2024-01-31";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "plasma";
     repo = "latte-dock";
-    rev = "4f93251d8c635c6150483ecb321eb276f34d4280";
-    sha256 = "sha256-oEfKfsVIAmYgQ7+WyBEQfVpI4IndWhYXWBsJE8bNNyI=";
+    rev = "131ee4d39ce8913b2de8f9a673903225345c7a38";
+    sha256 = "sha256-C1FvgkdxCzny+F6igS2YjsHOpkK34wl6je2tHlGQwU0=";
   };
 
   buildInputs = [ plasma-framework plasma-wayland-protocols qtwayland xorg.libpthreadstubs xorg.libXdmcp xorg.libSM wayland plasma-workspace plasma-desktop ];
