From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacs: add panchoh as maintainer
Date: Wed, 26 Mar 2025 20:56:58 +0000
Message-ID: <393504.patch.4e7ffc614155@nixpkgs.nixlore.dev>
In-Reply-To: <393504@nixpkgs.nixlore.dev>
References: <393504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393504/commits/4e7ffc614155e97223f1137ba67caa72d70680ca
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/sources.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 23ce17d40b89..952d8e5aeab7 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -86,6 +86,7 @@ let
               jwiegley
               lovek323
               matthewbauer
+              panchoh
             ];
             "macport" = with lib.maintainers; [ ];
           }
