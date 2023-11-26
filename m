From: "Oliver Koss" <oliver.koss06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qlog: add myself as maintainer
Date: Sun, 26 Nov 2023 01:31:03 +0000
Message-ID: <270025.patch.1be2f4db6789@nixpkgs.nixlore.dev>
In-Reply-To: <270025@nixpkgs.nixlore.dev>
References: <270025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270025/commits/1be2f4db6789caa8521f1b58ea46eac12dcdc44a
X-GitHub-Login: oliver-koss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qlog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/qlog/default.nix b/pkgs/applications/radio/qlog/default.nix
index 098b51954a4e..03add3ba34f9 100644
--- a/pkgs/applications/radio/qlog/default.nix
+++ b/pkgs/applications/radio/qlog/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     description = "Amateur radio logbook software";
     license = with licenses; [ gpl3Only ];
     homepage = "https://github.com/foldynl/QLog";
-    maintainers = with maintainers; [ mkg20001 ];
+    maintainers = with maintainers; [ oliver-koss mkg20001 ];
     platforms = with platforms; unix;
   };
 }
