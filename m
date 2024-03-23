From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ufbt: add platforms
Date: Sat, 23 Mar 2024 13:23:44 +0000
Message-ID: <298361.patch.e7909a903135@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/e7909a903135814d4165590fbec1d94c608c6594
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/ufbt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/build-managers/ufbt/default.nix b/pkgs/development/tools/build-managers/ufbt/default.nix
index baeca64c16fb..870746f9a912 100644
--- a/pkgs/development/tools/build-managers/ufbt/default.nix
+++ b/pkgs/development/tools/build-managers/ufbt/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
       homepage = "https://github.com/flipperdevices/flipperzero-ufbt";
       license = licenses.gpl3;
       maintainers = with maintainers; [ CodeRadu ];
+      platforms = platforms.linux;
     };
 }
