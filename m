From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang_26: 26.2.5.9 -> 26.2.5.10
Date: Sat, 29 Mar 2025 12:05:47 +0000
Message-ID: <394299.patch.f96256622a6b@nixpkgs.nixlore.dev>
In-Reply-To: <394299@nixpkgs.nixlore.dev>
References: <394299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394299/commits/f96256622a6bf355b174dcf89d50beddda4e4818
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-26.2.5.10
(cherry picked from commit 73044f4020ba1eca59a36b145e878d8bf7ea42e8)
---
 pkgs/development/interpreters/erlang/26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/26.nix b/pkgs/development/interpreters/erlang/26.nix
index b6322d8ac8f3..5bb6407f8d70 100644
--- a/pkgs/development/interpreters/erlang/26.nix
+++ b/pkgs/development/interpreters/erlang/26.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "26.2.5.9";
-  sha256 = "sha256-FRNVmaeBUCFLmfhE9JVb1DgC/MIoryDV7lvh+YayRNA=";
+  version = "26.2.5.10";
+  sha256 = "sha256-dnkt2tg2jQ4pHvkrUvDPmw7Bxsd5ECd/3lLvuScyFoc=";
 }
