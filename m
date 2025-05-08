From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-system-monitor: 6.5.0 -> 6.5.4
Date: Thu, 08 May 2025 11:28:00 +0000
Message-ID: <405203.patch.d979eb85d305@nixpkgs.nixlore.dev>
In-Reply-To: <405203@nixpkgs.nixlore.dev>
References: <405203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405203/commits/d979eb85d30524341a949ad9d4bf6e20ea62736c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.5.1 appears to fix a security issue reported by the
openSUSE security team.
https://security.opensuse.org/2025/05/07/deepin-desktop-removal.html#2024-09-02-deepin-system-monitor-added-d-bus-service-and-new-polkit-actions

https://github.com/linuxdeepin/deepin-system-monitor/blob/6.5.4/debian/changelog
(cherry picked from commit 80fb4ff98b93a46d6ac7f72cc3f53bf7165176f4)
---
 pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
index 80415ec8640d..e2bb8f298130 100644
--- a/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-system-monitor/default.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-system-monitor";
-  version = "6.5.0";
+  version = "6.5.4";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-UOF0/RBceuRX6AtI1p5qqHhbRDAhA7i0+seOrkAFFgI=";
+    hash = "sha256-xLlWQaoKC+/jgDD9sBikh5Z1QqDuCFcMulo0vqxJM7k=";
   };
 
   postPatch = ''
