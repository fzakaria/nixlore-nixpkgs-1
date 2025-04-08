From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wireguard-go: drop redundant ldflag
Date: Tue, 08 Apr 2025 02:49:08 +0000
Message-ID: <396987.patch.1c1e0be5547c@nixpkgs.nixlore.dev>
In-Reply-To: <396987@nixpkgs.nixlore.dev>
References: <396987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396987/commits/1c1e0be5547c44513fde78a1650714bee5816d59
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-go/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index b3101b3da3a2..b77c1ea2f827 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -33,10 +33,7 @@ buildGoModule (
 
     subPackages = [ "." ];
 
-    ldflags = [
-      "-s"
-      "-w"
-    ];
+    ldflags = [ "-s" ];
 
     # No tests besides the formatting one are in root.
     # We can't override subPackages per-phase (and we don't
