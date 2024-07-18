From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hareThirdParty.hare-ev: 0-unstable-2024-07-07 -> 0-unstable-2024-07-11
Date: Thu, 18 Jul 2024 05:47:47 +0000
Message-ID: <328096.patch.def1da0b7f30@nixpkgs.nixlore.dev>
In-Reply-To: <328096@nixpkgs.nixlore.dev>
References: <328096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328096/commits/def1da0b7f305d2afa7e9b9074c7c5c8bb068861
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/hare-third-party/hare-ev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index bbbe79e76ff0..5d2102a04d12 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "hare-ev";
-  version = "0-unstable-2024-07-07";
+  version = "0-unstable-2024-07-11";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "hare-ev";
-    rev = "aa01cdd0ba226ed9a4c5e6031e6aa7158aa05c9a";
-    hash = "sha256-xq6d2+BbHk2iLg50mtqXqhkky/P9GeRAulSD7ouMnrA=";
+    rev = "ed023beb4b4db88e22f608aa001682ac18cad230";
+    hash = "sha256-bZWVrxk3CMAHRnizRAqgT5wmRQaQ/Ua3AIAR5HZxMbE=";
   };
 
   nativeCheckInputs = [ hareHook ];
