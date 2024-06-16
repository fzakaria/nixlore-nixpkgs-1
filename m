From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] android-studio: add numinit as maintainer
Date: Sun, 16 Jun 2024 06:35:49 +0000
Message-ID: <320193.patch.78aaac37fe4e@nixpkgs.nixlore.dev>
In-Reply-To: <320193@nixpkgs.nixlore.dev>
References: <320193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320193/commits/78aaac37fe4e5d4b088d53d1c8ab894fb8dc8fb2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ac0fcce4232bb501ae44c1a741da5f4b586eb90)
---
 pkgs/applications/editors/android-studio/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index ac210d20d2f8..b47c1ff9b0cd 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -276,9 +276,9 @@ let
       # source-code itself).
       platforms = [ "x86_64-linux" ];
       maintainers = with maintainers; rec {
-        stable = [ alapshin ];
-        beta = [ alapshin ];
-        canary = [ alapshin ];
+        stable = [ alapshin numinit ];
+        beta = [ alapshin numinit ];
+        canary = [ alapshin numinit ];
         dev = canary;
       }."${channel}";
       mainProgram = pname;
