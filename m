From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/re/regolith-rofication/package.nix
Date: Mon, 10 Mar 2025 06:40:03 +0000
Message-ID: <388609.patch.5ab848805b76@nixpkgs.nixlore.dev>
In-Reply-To: <388609@nixpkgs.nixlore.dev>
References: <388609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388609/commits/5ab848805b7614df8de75f740ac5a3c190e6ee80
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/re/regolith-rofication/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/regolith-rofication/package.nix b/pkgs/by-name/re/regolith-rofication/package.nix
index a969f8b5df3c..cda3be6c8122 100644
--- a/pkgs/by-name/re/regolith-rofication/package.nix
+++ b/pkgs/by-name/re/regolith-rofication/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "regolith-linux";
     repo = "regolith-rofication";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Bn57hHuW1yGxBBSiqXCIAbhB5ayY9TvZ8Mfn8I47y8E=";
   };
 
