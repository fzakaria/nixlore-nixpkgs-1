From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] rtl-sdr: add myself as maintainer
Date: Wed, 17 Apr 2024 09:32:27 +0000
Message-ID: <304756.patch.608072151ba6@nixpkgs.nixlore.dev>
In-Reply-To: <304756@nixpkgs.nixlore.dev>
References: <304756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304756/commits/608072151ba6978a86f0ea69d21c4f43d0c78ba4
X-GitHub-Login: NorfairKing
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
