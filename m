From: "Niklas" <44636701+MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: build with Python 3.11
Date: Fri, 26 Jul 2024 18:54:59 +0000
Message-ID: <330241.patch.9694e917b9a9@nixpkgs.nixlore.dev>
In-Reply-To: <330241@nixpkgs.nixlore.dev>
References: <330241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330241/commits/9694e917b9a9102bd8a92ea0de174aa5bbf1a410
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a64931c538f..c8619d7c35e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6901,7 +6901,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  cobang = python3Packages.callPackage ../applications/misc/cobang {
+  cobang = python311Packages.callPackage ../applications/misc/cobang {
     gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
   };
 
