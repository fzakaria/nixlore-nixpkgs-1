From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sly: 0.4.0 -> 1.0.0
Date: Tue, 28 Jan 2025 06:24:02 +0000
Message-ID: <377493.patch.977807401ca6@nixpkgs.nixlore.dev>
In-Reply-To: <377493@nixpkgs.nixlore.dev>
References: <377493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377493/commits/977807401ca6381757cea934ec6ba5f31424cb51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
index e71d3e3cc21d..61ed9297c365 100644
--- a/pkgs/by-name/sl/sly/package.nix
+++ b/pkgs/by-name/sl/sly/package.nix
@@ -4,12 +4,12 @@
   flutter,
 }:
 let
-  version = "0.4.0";
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "kra-mo";
     repo = "sly";
     rev = "v${version}";
-    hash = "sha256-P7LhhXQQDRsDQ8bZgfvWazLRMYVGhFhMTD41fgs718g=";
+    hash = "sha256-pFTP+oDY3pCSgO26ZtqUR+puMJSFZAEdbM2AqmfkNX8=";
   };
 in
 flutter.buildFlutterApplication {
