From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.speechrecognition: add changelog to meta
Date: Mon, 06 May 2024 08:11:00 +0000
Message-ID: <309493.patch.6c412b44afcc@nixpkgs.nixlore.dev>
In-Reply-To: <309493@nixpkgs.nixlore.dev>
References: <309493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309493/commits/6c412b44afcc5a8bf79fbcbca5dff89544f81b90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/speechrecognition/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/speechrecognition/default.nix b/pkgs/development/python-modules/speechrecognition/default.nix
index 264eec536b17..93d7f230d856 100644
--- a/pkgs/development/python-modules/speechrecognition/default.nix
+++ b/pkgs/development/python-modules/speechrecognition/default.nix
@@ -57,6 +57,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Speech recognition module for Python, supporting several engines and APIs, online and offline";
     homepage = "https://github.com/Uberi/speech_recognition";
+    changelog = "https://github.com/Uberi/speech_recognition/releases/tag/${version}";
     license = with licenses; [ gpl2Only bsd3 ];
     maintainers = with maintainers; [ fab ];
   };
