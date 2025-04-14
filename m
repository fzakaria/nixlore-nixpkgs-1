From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] edgetx: add myself as maintainer
Date: Mon, 14 Apr 2025 23:52:52 +0000
Message-ID: <398715.patch.a5b9b780605a@nixpkgs.nixlore.dev>
In-Reply-To: <398715@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715/commits/a5b9b780605aeb81d6feb1b7b718ae5f2e2f1c92
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edgetx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 8083589d3f06..12f6516b0186 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -177,6 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
       elitak
       lopsided98
       wucke13
+      xokdvium
     ];
   };
 })
