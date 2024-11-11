From: "Alexei" <alexei_sylver1@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update yandex-browser/package.nix
Date: Mon, 11 Nov 2024 13:00:44 +0000
Message-ID: <355201.patch.62e58f5c996a@nixpkgs.nixlore.dev>
In-Reply-To: <355201@nixpkgs.nixlore.dev>
References: <355201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355201/commits/62e58f5c996a44fd6a2d32ed92d0269390cb2dc0
X-GitHub-Login: AlexeiKharchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix hash path yandex-browser-stable_24.7.1.1120-1_amd64.deb
nix hash path yandex-browser-beta_24.10.2.722-1_amd64.deb
nix hash path yandex-browser-corporate_24.7.6.1016-1_amd64.deb
---
 pkgs/by-name/ya/yandex-browser/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-browser/package.nix b/pkgs/by-name/ya/yandex-browser/package.nix
index 69815d9b16e7..b786e33b1d83 100644
--- a/pkgs/by-name/ya/yandex-browser/package.nix
+++ b/pkgs/by-name/ya/yandex-browser/package.nix
@@ -60,9 +60,9 @@ let
   }.${edition};
 
   hash = {
-    corporate = "";
-    beta = "";
-    stable = "";
+    corporate = "sha256-hHVNpKgMlwXzsZkmC5We6KVtmNuZSsElxbkm6ls7AUw=";
+    beta = "sha256-djwWH2uWXXjHpCvzDWDbtNH3rRHPU84UeEqYYYMpT9s=";
+    stable = "sha256-uBLwsTx6uqzyB8WHl59R85/EylaXedbwQHmiL6x2kZ8=";
   }.${edition};
 
   app = {
