From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vesktop: don't use system vencord by default
Date: Fri, 10 May 2024 22:39:57 +0000
Message-ID: <310696.patch.94b6d81e72bb@nixpkgs.nixlore.dev>
In-Reply-To: <310696@nixpkgs.nixlore.dev>
References: <310696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310696/commits/94b6d81e72bb8a9de07e8e9d458c9f73abcb1e9b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 8b06a570dedc..822f1b60d1b8 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -19,7 +19,7 @@
 , withTTS ? true
   # Enables the use of vencord from nixpkgs instead of
   # letting vesktop manage it's own version
-, withSystemVencord ? true
+, withSystemVencord ? false
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
