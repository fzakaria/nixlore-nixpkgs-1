From: "Stuart MacDonald" <stuart.macd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keybase-gui: update to 6.2.4
Date: Thu, 04 Jan 2024 23:05:36 +0000
Message-ID: <278795.patch.bfcf94dfdea0@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795/commits/bfcf94dfdea0d79aa2edd7f7bbc186d3ba51c55f
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index dc7cfc4408f6..ed6dd7e11c89 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -116,4 +116,4 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.bsd3;
   };
-}
\ No newline at end of file
+}
