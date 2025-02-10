From: "Tim Englart" <timenglartdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/autobrr: update serivce default port value to be a number
Date: Mon, 10 Feb 2025 06:37:15 +0000
Message-ID: <380826.patch.5555f5f846be@nixpkgs.nixlore.dev>
In-Reply-To: <380826@nixpkgs.nixlore.dev>
References: <380826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380826/commits/5555f5f846bea2dcc70a66e118a34411c5629c27
X-GitHub-Login: TimEnglart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autobrr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
index c898351c4316..9ea4cef85ac5 100644
--- a/nixos/modules/services/misc/autobrr.nix
+++ b/nixos/modules/services/misc/autobrr.nix
@@ -31,7 +31,7 @@ in
         type = lib.types.submodule { freeformType = configFormat.type; };
         default = {
           host = "127.0.0.1";
-          port = "7474";
+          port = 7474;
           checkForUpdates = true;
         };
         example = {
