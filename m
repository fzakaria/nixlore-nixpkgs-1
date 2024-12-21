From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-ev: 0-unstable-2024-08-06 -> 0-unstable-2024-12-13
Date: Sat, 21 Dec 2024 06:59:50 +0000
Message-ID: <367032.patch.620b8fb2c788@nixpkgs.nixlore.dev>
In-Reply-To: <367032@nixpkgs.nixlore.dev>
References: <367032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367032/commits/620b8fb2c788919921085e5fd502a71634c27a1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-ev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index 8382642ac052..8080794f4398 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "hare-ev";
-  version = "0-unstable-2024-08-06";
+  version = "0-unstable-2024-12-13";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ev";
-    rev = "7de2b827e5e680e315697b97be142aebe71ec58f";
-    hash = "sha256-0RJqtYy3zGzy32WbR1pxsc3/B1VjUzJcVydqLxwmYSE=";
+    rev = "7f80dcbeb09f4dd743cdccfb2cfed10bfdeb07ab";
+    hash = "sha256-cwBmkwQUeOBjTbDor44ZNowZkJ0ifrbr+ST5j5dUJm8=";
   };
 
   nativeCheckInputs = [ hareHook ];
