From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ricochet-refresh: use protobuf_21
Date: Thu, 16 May 2024 14:26:14 +0000
Message-ID: <312226.patch.8309083e7809@nixpkgs.nixlore.dev>
In-Reply-To: <312226@nixpkgs.nixlore.dev>
References: <312226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312226/commits/8309083e78095d2cf6ff3285882c26887b946f8f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ricochet-refresh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index 4d753b760d69..8b09eb3e9bbe 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -3,13 +3,13 @@
 , fetchFromGitHub
 , qt5
 , openssl
-, protobuf3_20  # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
+, protobuf_21  # https://github.com/blueprint-freespeech/ricochet-refresh/issues/178
 , pkg-config
 , cmake
 }:
 
 let
-  protobuf = protobuf3_20;
+  protobuf = protobuf_21;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ricochet-refresh";
