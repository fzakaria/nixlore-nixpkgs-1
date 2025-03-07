From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron{,-bin}: add tomasajt as a maintainer
Date: Fri, 07 Mar 2025 13:21:12 +0000
Message-ID: <387906.patch.975fd85f7783@nixpkgs.nixlore.dev>
In-Reply-To: <387906@nixpkgs.nixlore.dev>
References: <387906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387906/commits/975fd85f7783eb5d039569fec3398b90eefa3b99
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/binary/generic.nix | 1 +
 pkgs/development/tools/electron/common.nix         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index df92207ec0b2..775cc570814b 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -46,6 +46,7 @@ let
     maintainers = with maintainers; [
       yayayayaka
       teutat3s
+      tomasajt
     ];
     platforms = [
       "x86_64-darwin"
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index fe2b81e7ad8d..df741f68ebe9 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -280,6 +280,7 @@ in
     maintainers = with maintainers; [
       yayayayaka
       teutat3s
+      tomasajt
     ];
     mainProgram = "electron";
     hydraPlatforms =
