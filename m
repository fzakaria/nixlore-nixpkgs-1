From: "Aleksey Zhukov" <353748+alezkv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/sheldon/default.nix
Date: Thu, 08 Feb 2024 13:21:44 +0000
Message-ID: <287249.patch.84b1a1eb05ce@nixpkgs.nixlore.dev>
In-Reply-To: <287249@nixpkgs.nixlore.dev>
References: <287249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287249/commits/84b1a1eb05ce4a1867746f21b2fa2e8cb224b474
X-GitHub-Login: alezkv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/tools/misc/sheldon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
index eb26e9f0c3ff..946d1971085a 100644
--- a/pkgs/tools/misc/sheldon/default.nix
+++ b/pkgs/tools/misc/sheldon/default.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "rossmacarthur";
     repo = pname;
-    rev = "9a56dcfc79c6e9f9bcf8480c162c50db013bb172";
+    rev = version;
     hash = "sha256-foIC60cD2U8/w40CVEgloa6lPKq/+dml70rBroY5p7Q=";
   };
 
