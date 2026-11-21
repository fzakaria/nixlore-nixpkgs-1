From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgfmt: 2.3.2 -> 2.3.6
Date: Sat, 21 Nov 2026 00:16:02 +0000
Message-ID: <591089.patch.125d5566203d@nixpkgs.nixlore.dev>
In-Reply-To: <591089@nixpkgs.nixlore.dev>
References: <591089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591089/commits/125d5566203d750d8fabccf8e1df4ef6d02c11a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgfmt/package.nix b/pkgs/by-name/pg/pgfmt/package.nix
index ed474f138eb9..e6def654b324 100644
--- a/pkgs/by-name/pg/pgfmt/package.nix
+++ b/pkgs/by-name/pg/pgfmt/package.nix
@@ -9,16 +9,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "pgfmt";
-  version = "2.3.2";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "gmr";
     repo = "pgfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHSgmuqocrJoLsK1dU2jt2M4DiTupxAM42GvDx0VyI8=";
+    hash = "sha256-016deol54hFgtDu/Bk9rLPX8WXgaJObqfwmL19iEIJQ=";
   };
 
-  cargoHash = "sha256-crpVd2xKBtKnFJhdzB3+t1qVXGDVjrf6adGZeAOQzPg=";
+  cargoHash = "sha256-rQPBsdv74ZO8WCXb1fxhIqMB6RDlZRWOQ4Vh1V+p+Qk=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
