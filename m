From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git: add philiptaron as a maintainer
Date: Tue, 08 Jul 2025 22:41:19 +0000
Message-ID: <423646.patch.b60db5397c30@nixpkgs.nixlore.dev>
In-Reply-To: <423646@nixpkgs.nixlore.dev>
References: <423646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423646/commits/b60db5397c30b7835b60ee2fece497e1bda9b926
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested at
https://github.com/NixOS/nixpkgs/pull/417515#pullrequestreview-2939689572

(cherry picked from commit b27ce01ca7a14b6863ca5535c79ae5247fe5a256)
---
 pkgs/applications/version-management/git/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 594ea934debc..edda33b5aa36 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -574,6 +574,7 @@ stdenv.mkDerivation (finalAttrs: {
       globin
       kashw2
       me-and
+      philiptaron
     ];
     mainProgram = "git";
   };
