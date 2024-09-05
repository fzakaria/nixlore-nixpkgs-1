From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] jujutsu: remove unused `fetchpatch2` argument
Date: Thu, 05 Sep 2024 03:25:08 +0000
Message-ID: <339702.patch.95b9708a696a@nixpkgs.nixlore.dev>
In-Reply-To: <339702@nixpkgs.nixlore.dev>
References: <339702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339702/commits/95b9708a696af57009fb1a7946ff3dad5e01f16e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jujutsu/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 5099d2cc463f..f6afd5ee9661 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   rustPlatform,
   darwin,
   pkg-config,
