From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] firefoxpwa: remove adamcstephens as maintainer
Date: Tue, 14 Jan 2025 05:37:02 +0000
Message-ID: <373641.patch.108df6d0009f@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/108df6d0009fca6c199f08d501a702a00872fc15
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 35b9acd3d4c7b5beb7ac51795aaa0552b313913a)
---
 pkgs/by-name/fi/firefoxpwa/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 06830303c166..406eff6508cb 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -153,7 +153,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      adamcstephens
       camillemndn
       pasqui23
     ];
