From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bed: enable structuredAttrs
Date: Sat, 12 Dec 2026 11:34:54 +0000
Message-ID: <601269.patch.6368e776358b@nixpkgs.nixlore.dev>
In-Reply-To: <601269@nixpkgs.nixlore.dev>
References: <601269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601269/commits/6368e776358befe42fb59d129527e69b529b74c6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bed/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/bed/package.nix b/pkgs/by-name/be/bed/package.nix
index ef6d67eae377..5dfe23a1abc7 100644
--- a/pkgs/by-name/be/bed/package.nix
+++ b/pkgs/by-name/be/bed/package.nix
@@ -17,6 +17,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-8AwMG52PVXeFUkj0I8XGk8t/+trVzcPFRUPr1Lbsh2E=";
   };
   vendorHash = "sha256-tp83T6V4HM7SgpZASMWnIoqgw/s/DhdJMsCu2C6OuTo=";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ which ];
 
