From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang_25: 25.3.2.20 -> 25.3.2.21
Date: Fri, 09 May 2025 14:33:04 +0000
Message-ID: <405604.patch.86003e6dea86@nixpkgs.nixlore.dev>
In-Reply-To: <405604@nixpkgs.nixlore.dev>
References: <405604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405604/commits/86003e6dea8624a9ae37568843c6572c35ad9388
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-25.3.2.21
---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index 8b95d871ca38..9724df2a3c3f 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.20";
-  sha256 = "sha256-7+pv4DVwMe3f7J/D1ZKz6iN1HyVwSVM0X5f+rdUL5nc=";
+  version = "25.3.2.21";
+  sha256 = "sha256-AfDsGrOAPwGdptrL2vkHnSu1OEMfeiwZ/gAbTBslGMc=";
 }
