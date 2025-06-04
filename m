From: "Kalle Fagerberg" <kalle.fagerberg@riskident.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-klock: 0.8.0 -> 0.8.1
Date: Wed, 04 Jun 2025 11:13:29 +0000
Message-ID: <413873.patch.e677a7a7c297@nixpkgs.nixlore.dev>
In-Reply-To: <413873@nixpkgs.nixlore.dev>
References: <413873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413873/commits/e677a7a7c29706e1a7a01e8224173114c09fe83b
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-klock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-klock/package.nix b/pkgs/by-name/ku/kubectl-klock/package.nix
index ba056902714d..9564a40b22e4 100644
--- a/pkgs/by-name/ku/kubectl-klock/package.nix
+++ b/pkgs/by-name/ku/kubectl-klock/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
   pname = "kubectl-klock";
-  version = "0.8.0";
+  version = "0.8.1";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -15,7 +15,7 @@ buildGoModule rec {
     owner = "applejag";
     repo = "kubectl-klock";
     rev = "v${version}";
-    hash = "sha256-1t/DJ6cTikAl2edJFfDzXAB8OgdZSjk1C7vOGXyTu0U=";
+    hash = "sha256-WKWaQ7VKzlfgYb5B/GmcUKTjxfFRctt+N+zRJcOGukA=";
   };
 
   ldflags = [
