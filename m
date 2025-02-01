From: "tjk918" <36288711+tjk918@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add fetchpatch dependency
Date: Sat, 01 Feb 2025 01:09:21 +0000
Message-ID: <378393.patch.4958f38b3851@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393/commits/4958f38b3851ab675408a30547c298a64ffc2e21
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index ae264fa5adf7..ce42f5fb54c8 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -6,6 +6,7 @@
 , expat
 , fetchCrate
 , fetchFromGitLab
+, fetchpatch
 , file
 , flex
 , glslang
