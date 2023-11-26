From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fnott: enable `strictDeps`
Date: Sun, 26 Nov 2023 16:14:34 +0000
Message-ID: <270182.patch.54da1811a0d0@nixpkgs.nixlore.dev>
In-Reply-To: <270182@nixpkgs.nixlore.dev>
References: <270182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270182/commits/54da1811a0d07928a278c81c194ae00387a0ace2
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index 4f944862e317..8e4327bc80c3 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-8SKInlj54BP3Gn/DNVoLN62+Dfa8G5d/q2xGUXXdsjo=";
   };
 
+  strictDeps = true;
   depsBuildBuild = [
     pkg-config
   ];
