From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dablin: fix license
Date: Thu, 26 Sep 2024 21:36:49 +0000
Message-ID: <344742.patch.f18347fd0705@nixpkgs.nixlore.dev>
In-Reply-To: <344742@nixpkgs.nixlore.dev>
References: <344742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344742/commits/f18347fd0705820d375426d985369eddb1b501b8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/dablin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/dablin/default.nix b/pkgs/applications/radio/dablin/default.nix
index 5ccce0a2dc36..3f0944c2de02 100644
--- a/pkgs/applications/radio/dablin/default.nix
+++ b/pkgs/applications/radio/dablin/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Play DAB/DAB+ from ETI-NI aligned stream";
     homepage = "https://github.com/Opendigitalradio/dablin";
-    license = with licenses; [ gpl3 lgpl21 ];
+    license = with licenses; [ gpl3Plus lgpl21Only ];
     platforms = platforms.linux;
     maintainers = [ maintainers.markuskowa ];
   };
