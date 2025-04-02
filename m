From: "Minh Tran" <33189614+minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ov: add `meta.mainProgram`
Date: Wed, 02 Apr 2025 02:55:12 +0000
Message-ID: <395362.patch.15cd2e6e26b0@nixpkgs.nixlore.dev>
In-Reply-To: <395362@nixpkgs.nixlore.dev>
References: <395362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395362/commits/15cd2e6e26b0df48ed2c0e8b5c9c20df1d2613c3
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ov/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ov/ov/package.nix b/pkgs/by-name/ov/ov/package.nix
index 9e7e665de45d..cbdfb0f79d5e 100644
--- a/pkgs/by-name/ov/ov/package.nix
+++ b/pkgs/by-name/ov/ov/package.nix
@@ -77,5 +77,6 @@ buildGoModule rec {
       farcaller
       figsoda
     ];
+    mainProgram = "ov";
   };
 }
