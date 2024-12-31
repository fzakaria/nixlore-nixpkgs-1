From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-ev: 0-unstable-2024-12-13 -> 0-unstable-2024-12-29
Date: Tue, 31 Dec 2024 06:29:14 +0000
Message-ID: <369580.patch.720f3e9804e1@nixpkgs.nixlore.dev>
In-Reply-To: <369580@nixpkgs.nixlore.dev>
References: <369580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369580/commits/720f3e9804e1ec9b148c7c8a1bd49d6ac600349c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-ev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index 8080794f4398..d7a004954f96 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "hare-ev";
-  version = "0-unstable-2024-12-13";
+  version = "0-unstable-2024-12-29";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ev";
-    rev = "7f80dcbeb09f4dd743cdccfb2cfed10bfdeb07ab";
-    hash = "sha256-cwBmkwQUeOBjTbDor44ZNowZkJ0ifrbr+ST5j5dUJm8=";
+    rev = "48bf3855a48467579321ba56c3406e574b046638";
+    hash = "sha256-fWdmZj8j3CSVsWX7Yxf42iGwSZc0ae5/hTNtdeo9dkw=";
   };
 
   nativeCheckInputs = [ hareHook ];
