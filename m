From: "Noah Syrkis" <noah@syrkis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix 0.0.1-alpha.8 -> 0.0.1-alpha.9
Date: Thu, 12 Jun 2025 04:15:42 +0000
Message-ID: <416036.patch.0bacb101b135@nixpkgs.nixlore.dev>
In-Reply-To: <416036@nixpkgs.nixlore.dev>
References: <416036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416036/commits/0bacb101b135886c9b0f6feab802fd4427e5a179
X-GitHub-Login: syrkis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/ty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index fb7fc3989273..b9e0fd6ce0b6 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.1-alpha.8";
+  version = "0.0.1-alpha.9";
 
   src = fetchFromGitHub {
     owner = "astral-sh";
