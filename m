From: "Manfred Gawlas" <103445310+pingponghero12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Rev changed to commit id
Date: Fri, 14 Feb 2025 14:09:32 +0000
Message-ID: <382059.patch.edd3775f8212@nixpkgs.nixlore.dev>
In-Reply-To: <382059@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059/commits/edd3775f82121bc37a390cdf65ae2343a257af23
X-GitHub-Login: pingponghero12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/pd/pdftms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
index ca6d01c73c7b..f05a203ad4a0 100644
--- a/pkgs/by-name/pd/pdftms/package.nix
+++ b/pkgs/by-name/pd/pdftms/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "pingponghero12";
     repo = "pdftms";
-    rev = "main";
+    rev = "c06fb29e9bd8d7cdd441c9d8e4ff05af0c0ed229";
     sha256 = "sha256-ig7L0/DOcTpKiODbWGfYMmLjlXgb4Am5sPQzf/Eo1hY=";
   };
 
