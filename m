From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wootility: 4.7.3 -> 4.7.4
Date: Wed, 26 Feb 2025 12:42:10 +0000
Message-ID: <385243.patch.710660d74c45@nixpkgs.nixlore.dev>
In-Reply-To: <385243@nixpkgs.nixlore.dev>
References: <385243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385243/commits/710660d74c45f9239a150946af78a922c02d3a70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wootility/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 0fc6ee6a4076..cd86aee0bc9a 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -7,10 +7,10 @@
 
 let
   pname = "wootility";
-  version = "4.7.3";
+  version = "4.7.4";
   src = fetchurl {
     url = "https://s3.eu-west-2.amazonaws.com/wooting-update/wootility-lekker-linux-latest/wootility-lekker-${version}.AppImage";
-    sha256 = "sha256-5S4Yz2VymKfT1uBXYufb6MWx1aMbGn4ufT8RITJtuPc=";
+    sha256 = "sha256-NiQgYuhd1ULWU/mAMJkaQNU/zwOZV1uPS5LHOAV64Yg=";
   };
 in
 
