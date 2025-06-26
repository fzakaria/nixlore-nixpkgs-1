From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor-recipes: use standard-imghdr
Date: Thu, 26 Jun 2025 02:49:20 +0000
Message-ID: <420099.patch.a46def9416ec@nixpkgs.nixlore.dev>
In-Reply-To: <420099@nixpkgs.nixlore.dev>
References: <420099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420099/commits/a46def9416ececed1e07e9c7b4eff1d0642040bf
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tandoor-recipes/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tandoor-recipes/package.nix b/pkgs/by-name/ta/tandoor-recipes/package.nix
index bac94a1c5492..16beda51bee5 100644
--- a/pkgs/by-name/ta/tandoor-recipes/package.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/package.nix
@@ -80,6 +80,7 @@ python.pkgs.buildPythonPackage {
     pyjwt
     python3-openid
     python3-saml
+    standard-imghdr
   ];
 
   configurePhase = ''
