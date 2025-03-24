From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] diffr: remove davidtwco as maintainer
Date: Mon, 24 Mar 2025 14:36:14 +0000
Message-ID: <392726.patch.04ffb365ecff@nixpkgs.nixlore.dev>
In-Reply-To: <392726@nixpkgs.nixlore.dev>
References: <392726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392726/commits/04ffb365ecff642efac1ad91d4b2a7b22e6caa77
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/diffr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/diffr/default.nix b/pkgs/tools/text/diffr/default.nix
index 97e0247df632..e3502dd3c54f 100644
--- a/pkgs/tools/text/diffr/default.nix
+++ b/pkgs/tools/text/diffr/default.nix
@@ -31,6 +31,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "diffr";
     homepage = "https://github.com/mookid/diffr";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ davidtwco ];
+    maintainers = [ ];
   };
 }
