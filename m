From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_28: 28.0-rc3 -> 28.0-rc4
Date: Mon, 05 May 2025 19:44:01 +0000
Message-ID: <404457.patch.9675ad1b6345@nixpkgs.nixlore.dev>
In-Reply-To: <404457@nixpkgs.nixlore.dev>
References: <404457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404457/commits/9675ad1b63452dfe4b07a09b9fb093ddcc40ceae
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.erlang.org/news/179
https://github.com/erlang/otp/releases/tag/OTP-28.0-rc4
---
 pkgs/development/interpreters/erlang/28.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/28.nix b/pkgs/development/interpreters/erlang/28.nix
index e9c1be187ca1..3eb0d72a42de 100644
--- a/pkgs/development/interpreters/erlang/28.nix
+++ b/pkgs/development/interpreters/erlang/28.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "28.0-rc3";
-  sha256 = "sha256-ky0vjMi028tVJwLs5dw8Nx2w1/v763fEemxJL0WPRIA=";
+  version = "28.0-rc4";
+  sha256 = "sha256-CZAs1lqzTWyNoKhEpHdYnFYOfHRX00X2CimC4VeA0MA=";
 }
