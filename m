From: "yadokani389" <yadokani389@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sptlrx: 1.2.2 -> 1.2.3
Date: Thu, 03 Apr 2025 08:00:00 +0000
Message-ID: <395692.patch.1f9081e16f46@nixpkgs.nixlore.dev>
In-Reply-To: <395692@nixpkgs.nixlore.dev>
References: <395692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395692/commits/1f9081e16f4640dea990fae658a5013fef007e00
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sptlrx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/sptlrx/package.nix b/pkgs/by-name/sp/sptlrx/package.nix
index 4c20e7a6d59a..33382b95ffb4 100644
--- a/pkgs/by-name/sp/sptlrx/package.nix
+++ b/pkgs/by-name/sp/sptlrx/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "sptlrx";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "raitonoberu";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-b8ALhEjolH0RH+I9HVQeOagPBi2isLNUxqKdj5u2O9s=";
+    hash = "sha256-G8nYJZkXTtpgyBXrSO16hDVfsi3rmS92SddpmVgNN7Y=";
   };
 
-  vendorHash = "sha256-pExSQcYjqliZZg/91t52yk6UJ4QCbpToMpONIFUNkwc=";
+  vendorHash = "sha256-NHXR1jwVNha9yNbI//l2OZ7Lny+9X0nB/Sg5m5gJEiQ=";
 
   ldflags = [
     "-s"
