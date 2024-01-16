From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [DO NOT MERGE] Add invalid nix code
Date: Tue, 16 Jan 2024 19:43:39 +0000
Message-ID: <281380.patch.061997462d43@nixpkgs.nixlore.dev>
In-Reply-To: <281380@nixpkgs.nixlore.dev>
References: <281380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281380/commits/061997462d43d50d671e167680659edae1780060
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 9643c9ba048e..f6f2217e800a 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -8,6 +8,7 @@ let
 in
 
 rec {
+this is not valid nix;
 
   /*
     Run the shell command `buildCommand` to produce a store path named `name`.
