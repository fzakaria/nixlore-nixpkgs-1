From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] ubidump: use callPackage instead of python3Packages.callPackage
Date: Thu, 03 Apr 2025 15:25:01 +0000
Message-ID: <395785.patch.72d7b11d76cd@nixpkgs.nixlore.dev>
In-Reply-To: <395785@nixpkgs.nixlore.dev>
References: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785/commits/72d7b11d76cd834bf4d3f2d6bced6980cd765e8e
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4c35aeb77df..e1a2d90143b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5464,7 +5464,7 @@ with pkgs;
 
   twurl = callPackage ../tools/misc/twurl { };
 
-  ubidump = python3Packages.callPackage ../tools/filesystems/ubidump { };
+  ubidump = callPackage ../tools/filesystems/ubidump { };
 
   ubpm = libsForQt5.callPackage ../applications/misc/ubpm { };
 
