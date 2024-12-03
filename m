From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-cargo-tarball: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 12:40:42 +0000
Message-ID: <361437.patch.8f30f64aeebe@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437/commits/8f30f64aeebee8277c8d1fbc285c5f635c340c5c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-tarball/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index 973c13c6f476..0d5780a20248 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -33,6 +33,7 @@ in
   srcs ? [ ],
   patches ? [ ],
   sourceRoot ? "",
+  cargoRoot ? "",
   cargoUpdateHook ? "",
   nativeBuildInputs ? [ ],
   ...
