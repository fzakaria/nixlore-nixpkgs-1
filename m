From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unstableGitUpdater: fix typos
Date: Tue, 27 Feb 2024 08:40:58 +0000
Message-ID: <291760.patch.c7bfeb9a921f@nixpkgs.nixlore.dev>
In-Reply-To: <291760@nixpkgs.nixlore.dev>
References: <291760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291760/commits/c7bfeb9a921fe26da563cadda95ce2e687063934
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/unstable-updater.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
index 2e338635d091..2c3015419278 100644
--- a/pkgs/common-updater/unstable-updater.nix
+++ b/pkgs/common-updater/unstable-updater.nix
@@ -91,7 +91,7 @@ let
             depth=$(( $depth * 2 ))
         done
         if [[ -z "$last_tag" ]]; then
-            echo "Cound not found a tag within last 10000 commits" > /dev/stderr
+            echo "Could not find a tag within last 10000 commits" > /dev/stderr
             last_tag="0"
         fi
         if [[ -n "$tag_prefix" ]]; then
