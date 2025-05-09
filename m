From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_26: 26.2.5.11 -> 26.2.5.12
Date: Fri, 09 May 2025 14:30:17 +0000
Message-ID: <405602.patch.1fbc3bdd81b0@nixpkgs.nixlore.dev>
In-Reply-To: <405602@nixpkgs.nixlore.dev>
References: <405602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405602/commits/1fbc3bdd81b0f746c30d02e1450d9e3a23ae8f3c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-26.2.5.12
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 2c5f404ecb97..e8c1ea129030 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "26.2.5.11";
-  sha256 = "sha256-tAoI2LyipYLDvXKbn9pZd5RBaePHuF/ymppV4//ejLQ=";
+  version = "26.2.5.12";
+  sha256 = "sha256-q7rG83ioR0/bnAEzJZx5S17pQ91nE8R5+odHPVXngAI=";
 }
