From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/tests/sudo-rs: cleanup
Date: Wed, 25 Oct 2023 23:55:10 +0000
Message-ID: <263471.patch.211c4b054530@nixpkgs.nixlore.dev>
In-Reply-To: <263471@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471/commits/211c4b0545309a8a95a4026dca49793a61b0719e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
