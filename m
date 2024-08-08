From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sd-mux-ctrl: add newam as a maintainer
Date: Thu, 08 Aug 2024 00:33:34 +0000
Message-ID: <333120.patch.2740c9877942@nixpkgs.nixlore.dev>
In-Reply-To: <333120@nixpkgs.nixlore.dev>
References: <333120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333120/commits/2740c9877942f9e499ad6ec4b4d3ae981cdf53c4
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sd-mux-ctrl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
index 4f832a35eb30..4f6fbcbac2b5 100644
--- a/pkgs/tools/misc/sd-mux-ctrl/default.nix
+++ b/pkgs/tools/misc/sd-mux-ctrl/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     description = "Tool for controlling multiple sd-mux devices";
     homepage = "https://wiki.tizen.org/SD_MUX";
     license = licenses.asl20;
-    maintainers =  with maintainers; [ sarcasticadmin ];
+    maintainers =  with maintainers; [ newam sarcasticadmin ];
     platforms = platforms.unix;
     mainProgram = "sd-mux-ctrl";
   };
