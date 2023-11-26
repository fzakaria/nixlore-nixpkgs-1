From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/tests/sudo-rs: cleanup
Date: Sun, 26 Nov 2023 18:58:10 +0000
Message-ID: <270228.patch.39608712fb05@nixpkgs.nixlore.dev>
In-Reply-To: <270228@nixpkgs.nixlore.dev>
References: <270228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270228/commits/39608712fb05d607f36ce0f19997b3c3e4ebc319
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 211c4b0545309a8a95a4026dca49793a61b0719e)
---
 nixos/tests/sudo-rs.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/sudo-rs.nix b/nixos/tests/sudo-rs.nix
index 59a9280d862a..753e00686e95 100644
--- a/nixos/tests/sudo-rs.nix
+++ b/nixos/tests/sudo-rs.nix
@@ -24,7 +24,6 @@ in
 
         security.sudo-rs = {
           enable = true;
-          package = pkgs.sudo-rs;
           wheelNeedsPassword = false;
 
           extraRules = [
@@ -55,7 +54,6 @@ in
       };
 
       security.sudo-rs = {
-        package = pkgs.sudo-rs;
         enable = true;
         wheelNeedsPassword = false;
         execWheelOnly = true;
