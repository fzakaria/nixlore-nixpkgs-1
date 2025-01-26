From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: 0.19.0 -> 0.20.0
Date: Sun, 26 Jan 2025 02:27:14 +0000
Message-ID: <376870.patch.d5a884134272@nixpkgs.nixlore.dev>
In-Reply-To: <376870@nixpkgs.nixlore.dev>
References: <376870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376870/commits/d5a884134272d7c8ba7600a84b165df7e3ce1825
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 7229e439666b..469f2d6369c5 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "aerc";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromSourcehut {
     owner = "~rjarry";
     repo = "aerc";
     rev = version;
-    hash = "sha256-YlpR85jB6Il3UW4MTaf8pkilRVjkO0q/D/Yu+OiBX6Y=";
+    hash = "sha256-0ZSmmmj5PpSORL0s0SSNoZGzct9Ps8j0ILAUCpJOOBw=";
   };
 
   proxyVendor = true;
