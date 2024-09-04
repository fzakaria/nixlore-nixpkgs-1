From: "Hustler One" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revert version name change as suggested
Date: Wed, 04 Sep 2024 16:10:11 +0000
Message-ID: <339575.patch.b95a801c9ae1@nixpkgs.nixlore.dev>
In-Reply-To: <339575@nixpkgs.nixlore.dev>
References: <339575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339575/commits/b95a801c9ae11d9d44626d5706099889fcaa884c
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unl0kr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unl0kr/package.nix b/pkgs/by-name/un/unl0kr/package.nix
index e04716c81b4a..89bf64f2a9f4 100644
--- a/pkgs/by-name/un/unl0kr/package.nix
+++ b/pkgs/by-name/un/unl0kr/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unl0kr";
-  version = "unl0kr-2.0.3";
+  version = "2.0.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
