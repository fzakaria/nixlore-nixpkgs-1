From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.youtube-transcript-api: 0.6.2 -> 0.6.3
Date: Mon, 27 Jan 2025 09:03:05 +0000
Message-ID: <377253.patch.767cdd413cec@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/767cdd413cecba351ec81c2fbfa4c662980aabb0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jdepoix/youtube-transcript-api/releases/tag/v0.6.3
---
 .../python-modules/youtube-transcript-api/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/youtube-transcript-api/default.nix b/pkgs/development/python-modules/youtube-transcript-api/default.nix
index b1e7e7bf0916..a26d5f9ca60b 100644
--- a/pkgs/development/python-modules/youtube-transcript-api/default.nix
+++ b/pkgs/development/python-modules/youtube-transcript-api/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "youtube-transcript-api";
-  version = "0.6.2";
+  version = "0.6.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "jdepoix";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-xCB1XhXRq4jxyfst/n2wXj2k4dERm+/bVUJwP8b70gQ=";
+    hash = "sha256-ZoF9BOQLrq2GVCZ98I8C9qouUhwZKEPp0zlTAqyEoYk=";
   };
 
   propagatedBuildInputs = [ requests ];
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     description = "Python API which allows you to get the transcripts/subtitles for a given YouTube video";
     mainProgram = "youtube_transcript_api";
     homepage = "https://github.com/jdepoix/youtube-transcript-api";
-    changelog = "https://github.com/jdepoix/youtube-transcript-api/releases/tag/v${version}";
+    changelog = "https://github.com/jdepoix/youtube-transcript-api/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = [ ];
   };
