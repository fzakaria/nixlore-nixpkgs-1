From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] golangci-lint: 1.61.0 -> 1.62.0
Date: Mon, 11 Nov 2024 07:32:42 +0000
Message-ID: <355143.patch.d73ef7d053d3@nixpkgs.nixlore.dev>
In-Reply-To: <355143@nixpkgs.nixlore.dev>
References: <355143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355143/commits/d73ef7d053d3b124171d9a33f9bf33fec802f95f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/go/golangci-lint/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index 620dc94a8b03..db7219d8c523 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -2,16 +2,16 @@
 
 buildGo123Module rec {
   pname = "golangci-lint";
-  version = "1.61.0";
+  version = "1.62.0";
 
   src = fetchFromGitHub {
     owner = "golangci";
     repo = "golangci-lint";
     rev = "v${version}";
-    hash = "sha256-2YzVNOdasal27R92l6eVdeS81mAp0ZU6kYsC/Jfvkcg=";
+    hash = "sha256-9CT9+8wBjXflIYPtqTTMKaPySpDYGa0yUAhApcLIQ1k=";
   };
 
-  vendorHash = "sha256-mFDCRxbLq08yRd0ko3CCPJD2BZiCB0Gwd1g+/1oR6w8=";
+  vendorHash = "sha256-U79OfGm5EPuB8yTxLSLQKIBHuj/zzO4p5pXlvs+pVrU=";
 
   subPackages = [ "cmd/golangci-lint" ];
 
@@ -19,7 +19,6 @@ buildGo123Module rec {
 
   ldflags = [
     "-s"
-    "-w"
     "-X main.version=${version}"
     "-X main.commit=v${version}"
     "-X main.date=19700101-00:00:00"
