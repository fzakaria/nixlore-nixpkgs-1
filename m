From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl-sdr: add myself as maintainer
Date: Sun, 14 Apr 2024 16:10:19 +0000
Message-ID: <304063.patch.31ab33d346cb@nixpkgs.nixlore.dev>
In-Reply-To: <304063@nixpkgs.nixlore.dev>
References: <304063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304063/commits/31ab33d346cbf2b3715051151f1926bfd133cac1
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/rtl-sdr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/rtl-sdr/default.nix b/pkgs/applications/radio/rtl-sdr/default.nix
index 1b08033f31bb..f0bbba9b0a3b 100644
--- a/pkgs/applications/radio/rtl-sdr/default.nix
+++ b/pkgs/applications/radio/rtl-sdr/default.nix
@@ -31,7 +31,7 @@ let
         inherit (meta) longDescription homepage;
         description = "Software to turn the RTL2832U into a SDR receiver";
         license = licenses.gpl2Plus;
-        maintainers = with maintainers; [ bjornfor skovati ];
+        maintainers = with maintainers; [ bjornfor skovati Tungsten842 ];
         platforms = platforms.unix;
         mainProgram = "rtl_sdr";
       };
