From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlander: mark as broken
Date: Tue, 28 Nov 2023 22:13:37 +0000
Message-ID: <270740.patch.e7f2d627ba68@nixpkgs.nixlore.dev>
In-Reply-To: <270740@nixpkgs.nixlore.dev>
References: <270740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270740/commits/e7f2d627ba688c3c1aa3a729955b85ec88dc52d4
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removed azahi from maintainers.
---
 pkgs/applications/networking/browsers/moonlander/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/moonlander/default.nix b/pkgs/applications/networking/browsers/moonlander/default.nix
index 94bbbadecc91..1e4f45590faa 100644
--- a/pkgs/applications/networking/browsers/moonlander/default.nix
+++ b/pkgs/applications/networking/browsers/moonlander/default.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage rec {
     description = "Just another \"fancy\" Gemini client";
     homepage = "https://sr.ht/~admicos/moonlander/";
     license = licenses.mit;
-    maintainers = with maintainers; [ azahi ];
+    maintainers = [];
+    broken = true; # on hydra as of 2023-11-16, upstream is inactive
   };
 }
