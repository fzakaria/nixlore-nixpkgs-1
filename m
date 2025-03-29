From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang_25: 25.3.2.18 -> 25.3.2.19
Date: Sat, 29 Mar 2025 12:05:46 +0000
Message-ID: <394299.patch.8e6ce9fc6931@nixpkgs.nixlore.dev>
In-Reply-To: <394299@nixpkgs.nixlore.dev>
References: <394299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394299/commits/8e6ce9fc693128820b8a2c672f0dc6fa614c06b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-25.3.2.19
(cherry picked from commit d7a5945c91e12878df6238c1565b4dc75c4064c3)
---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index bd158cf04892..7fa30796e44c 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.18";
-  sha256 = "sha256-PmDEJ0o6s27K0+g9zUXkmwbqibXNWQkF412DFYizrd8=";
+  version = "25.3.2.19";
+  sha256 = "sha256-fd2YxFx/Skst+jRXAm4nLVxEIriu34lPRuBWvj+qaIk=";
 }
