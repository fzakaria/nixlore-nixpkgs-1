From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/pykms: suggest dual stack binding
Date: Sun, 05 Jan 2025 17:17:17 +0000
Message-ID: <371194.patch.69385dd35846@nixpkgs.nixlore.dev>
In-Reply-To: <371194@nixpkgs.nixlore.dev>
References: <371194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371194/commits/69385dd3584646c13c0af419a144db557c964e5a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92242097202b12f1224481f5d71ec6348eb34843)
---
 nixos/modules/services/misc/pykms.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
index 79db94ae037c..ef1825f66057 100644
--- a/nixos/modules/services/misc/pykms.nix
+++ b/nixos/modules/services/misc/pykms.nix
@@ -31,6 +31,7 @@ in
       listenAddress = lib.mkOption {
         type = lib.types.str;
         default = "0.0.0.0";
+        example = "::";
         description = "The IP address on which to listen.";
       };
 
