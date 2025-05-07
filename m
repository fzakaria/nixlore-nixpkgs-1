From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] typedload: explicitly specify the Gitea repository name
Date: Wed, 07 May 2025 19:46:47 +0000
Message-ID: <405037.patch.899d9d0c993f@nixpkgs.nixlore.dev>
In-Reply-To: <405037@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037/commits/899d9d0c993fabb1b4487240bd5d3a1f344332dc
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/typedload/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
index a66a8500c214..1faa0a4d44eb 100644
--- a/pkgs/development/python-modules/typedload/default.nix
+++ b/pkgs/development/python-modules/typedload/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "ltworf";
-    repo = pname;
+    repo = "typedload";
     rev = version;
     hash = "sha256-H7w2+yVsQPnvVD8Ro/Ibx5gECm/odF7ssV26JrXkN6w=";
   };
