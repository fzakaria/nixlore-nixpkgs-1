From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: nixfmt
Date: Wed, 19 Feb 2025 08:25:55 +0000
Message-ID: <383275.patch.42e7b59a9d15@nixpkgs.nixlore.dev>
In-Reply-To: <383275@nixpkgs.nixlore.dev>
References: <383275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383275/commits/42e7b59a9d157e1e0443a31051e02b5619ea0021
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v20.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 66dbd357f028..dca76d89b8b4 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -1,4 +1,3 @@
-
 {
   callPackage,
   fetchpatch2,
