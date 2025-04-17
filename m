From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_26: 26.2.5.10 -> 26.2.5.11
Date: Thu, 17 Apr 2025 03:08:35 +0000
Message-ID: <399368.patch.a08b5fbc7f4d@nixpkgs.nixlore.dev>
In-Reply-To: <399368@nixpkgs.nixlore.dev>
References: <399368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399368/commits/a08b5fbc7f4d00bd6578fa2a330d08e89e41da7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-26.2.5.11
https://github.com/erlang/otp/security/advisories/GHSA-37cp-fgq5-7wc2
(cherry picked from commit c5d316f6e27c3d10c104fe58c6e4b5eb8b830b12)
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index 5bb6407f8d70..2c5f404ecb97 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "26.2.5.10";
-  sha256 = "sha256-dnkt2tg2jQ4pHvkrUvDPmw7Bxsd5ECd/3lLvuScyFoc=";
+  version = "26.2.5.11";
+  sha256 = "sha256-tAoI2LyipYLDvXKbn9pZd5RBaePHuF/ymppV4//ejLQ=";
 }
