From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pat: 0.15.1 -> 0.16.0
Date: Sat, 26 Oct 2024 19:33:04 +0000
Message-ID: <351515.patch.3af37e816c7c@nixpkgs.nixlore.dev>
In-Reply-To: <351515@nixpkgs.nixlore.dev>
References: <351515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351515/commits/3af37e816c7ce55e058c41c20580e161c5984b0a
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
index 76fdca0507b7..6fe616312109 100644
--- a/pkgs/by-name/pa/pat/package.nix
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "pat";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "la5nta";
     repo = "pat";
     rev = "v${version}";
-    hash = "sha256-wNWqqGc4mf3z0ejMpU+jWhqCbjNJ2b6+pbBjDYKwKK8=";
+    hash = "sha256-JlqYdsAXs3pS5i59tiel+gxQsTrn5mUs0qLzjHxGZU0=";
   };
 
-  vendorHash = "sha256-m5yb6+TfRApw0ZROx9ZA3RPiKV+1DHo/73CNQpIfMlU=";
+  vendorHash = "sha256-Z6p0wiOY5l++nch64BJWGXleBgUNecTDm+yVCnmXvtU=";
 
   ldflags = [
     "-s"
