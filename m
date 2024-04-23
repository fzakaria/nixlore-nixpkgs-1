From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openvswitch*: add adamcstephens as maintainer
Date: Tue, 23 Apr 2024 13:04:06 +0000
Message-ID: <306277.patch.d0585adbbd3a@nixpkgs.nixlore.dev>
In-Reply-To: <306277@nixpkgs.nixlore.dev>
References: <306277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306277/commits/d0585adbbd3aa92244ebb10090edf7d67483e263
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvswitch/generic.nix b/pkgs/by-name/op/openvswitch/generic.nix
index 397e0f0bcbc2..9bd7c2e58c7b 100644
--- a/pkgs/by-name/op/openvswitch/generic.nix
+++ b/pkgs/by-name/op/openvswitch/generic.nix
@@ -131,8 +131,9 @@ stdenv.mkDerivation rec {
     homepage = "https://www.openvswitch.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      netixx
+      adamcstephens
       kmcopper
+      netixx
     ];
     platforms = platforms.linux;
   };
