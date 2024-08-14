From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.xfburn: 0.7.1 -> 0.7.2
Date: Wed, 14 Aug 2024 13:28:44 +0000
Message-ID: <334618.patch.a78aafe88de8@nixpkgs.nixlore.dev>
In-Reply-To: <334618@nixpkgs.nixlore.dev>
References: <334618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334618/commits/a78aafe88de8d9e22a6afd6975a5edfba68694f1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfburn/-/compare/xfburn-0.7.1...xfburn-0.7.2
---
 pkgs/desktops/xfce/applications/xfburn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfburn/default.nix b/pkgs/desktops/xfce/applications/xfburn/default.nix
index af652b1ad225..9212c6857c19 100644
--- a/pkgs/desktops/xfce/applications/xfburn/default.nix
+++ b/pkgs/desktops/xfce/applications/xfburn/default.nix
@@ -15,10 +15,10 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfburn";
-  version = "0.7.1";
+  version = "0.7.2";
   odd-unstable = false;
 
-  sha256 = "sha256-wKJ9O4V1b2SoqC4dDKKLg7u8IK9TcjVEa4ZxQv3UOOI=";
+  sha256 = "sha256-eJ+MxNdJiDTLW4GhrwgQIyFuOSTWsF34Oet9HJAtIqI=";
 
   nativeBuildInputs = [
     libxslt
