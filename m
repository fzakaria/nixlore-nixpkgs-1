From: "A1ca7raz" <7345998+A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] baidupcs-go: add a lower-case shortcut
Date: Thu, 27 Feb 2025 10:42:33 +0000
Message-ID: <385525.patch.693442b29d33@nixpkgs.nixlore.dev>
In-Reply-To: <385525@nixpkgs.nixlore.dev>
References: <385525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385525/commits/693442b29d332310b380a30c7ed8d1a31e543117
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baidupcs-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/baidupcs-go/package.nix b/pkgs/by-name/ba/baidupcs-go/package.nix
index f939d674d703..02cf013e0635 100644
--- a/pkgs/by-name/ba/baidupcs-go/package.nix
+++ b/pkgs/by-name/ba/baidupcs-go/package.nix
@@ -32,6 +32,7 @@ buildGoModule rec {
 
   postInstall = ''
     rm -f $out/bin/AndroidNDKBuild
+    ln -s $out/bin/BaiduPCS-Go $out/bin/baidupcs-go
   '';
 
   postVersionCheck = ''
