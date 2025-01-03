From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] pql: 0.1.0 -> 0.2.0
Date: Fri, 03 Jan 2025 10:28:32 +0000
Message-ID: <370551.patch.155ee7ec3442@nixpkgs.nixlore.dev>
In-Reply-To: <370551@nixpkgs.nixlore.dev>
References: <370551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370551/commits/155ee7ec3442150cc4947612dc58b74715aeb36d
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pq/pql/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pq/pql/package.nix b/pkgs/by-name/pq/pql/package.nix
index 590364b3a9cf..df0424707dc9 100644
--- a/pkgs/by-name/pq/pql/package.nix
+++ b/pkgs/by-name/pq/pql/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "pql";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "runreveal";
     repo = "pql";
     rev = "v${version}";
-    hash = "sha256-xNWwjDdnF4+IvS814iJlqCFYNOGNF2nHEnnbRqxJsjM=";
+    hash = "sha256-/112LQfIkya/9hzq3nxtpdSarHIshPw4mezNcKm4xyI=";
   };
 
-  vendorHash = "sha256-j/R+1PWfX+lmm99cHWSuo+v8RxKg089Bvb4rFHpmpfE=";
+  vendorHash = "sha256-hYCbwDChI7pnc9aZ/i2PffTwSBjUjc0Qc71D4EfUOI8=";
 
   ldflags = [
     "-s"
