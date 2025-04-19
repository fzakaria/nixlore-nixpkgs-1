From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint-langserver: re-enable check
Date: Sat, 19 Apr 2025 09:10:41 +0000
Message-ID: <400010.patch.fcc811bbb1d4@nixpkgs.nixlore.dev>
In-Reply-To: <400010@nixpkgs.nixlore.dev>
References: <400010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400010/commits/fcc811bbb1d420a85de5bfb571509d00e4caf349
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golangci-lint-langserver/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint-langserver/package.nix b/pkgs/by-name/go/golangci-lint-langserver/package.nix
index 34a13d3a6602..7a0f959cec5a 100644
--- a/pkgs/by-name/go/golangci-lint-langserver/package.nix
+++ b/pkgs/by-name/go/golangci-lint-langserver/package.nix
@@ -21,9 +21,6 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  # renable after https://github.com/nametake/golangci-lint-langserver/pull/52
-  doCheck = false;
-
   nativeCheckInputs = [
     golangci-lint
     writableTmpDirAsHomeHook
