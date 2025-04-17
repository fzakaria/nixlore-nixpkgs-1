From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_25: 25.3.2.19 -> 25.3.2.20
Date: Thu, 17 Apr 2025 00:42:14 +0000
Message-ID: <399349.patch.847c62ac4058@nixpkgs.nixlore.dev>
In-Reply-To: <399349@nixpkgs.nixlore.dev>
References: <399349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399349/commits/847c62ac4058df2f39766af607aa0c9b718425c9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-25.3.2.20
https://github.com/erlang/otp/security/advisories/GHSA-37cp-fgq5-7wc2
---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index 7fa30796e44c..8b95d871ca38 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.19";
-  sha256 = "sha256-fd2YxFx/Skst+jRXAm4nLVxEIriu34lPRuBWvj+qaIk=";
+  version = "25.3.2.20";
+  sha256 = "sha256-7+pv4DVwMe3f7J/D1ZKz6iN1HyVwSVM0X5f+rdUL5nc=";
 }
