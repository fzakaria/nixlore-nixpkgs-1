From: "oluceps" <secinia@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] go-graft: clarify license to agpl3Only
Date: Fri, 07 Mar 2025 08:47:48 +0000
Message-ID: <387824.patch.b59729a0ae95@nixpkgs.nixlore.dev>
In-Reply-To: <387824@nixpkgs.nixlore.dev>
References: <387824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387824/commits/b59729a0ae95c49ae352797acd166131df0225c2
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-graft/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-graft/package.nix b/pkgs/by-name/go/go-graft/package.nix
index 96bd24aa40a3..d3aa64278372 100644
--- a/pkgs/by-name/go/go-graft/package.nix
+++ b/pkgs/by-name/go/go-graft/package.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Command-line tool for one-click proxy in your research and development without installing v2ray or anything else";
     homepage = "https://github.com/mzz2017/gg";
-    license = licenses.agpl3Plus;
+    license = licenses.agpl3Only;
     maintainers = with maintainers; [
       xyenon
       oluceps
