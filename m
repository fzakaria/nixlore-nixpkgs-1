From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/development/python-modules/elevenlabs/default.nix
Date: Mon, 20 May 2024 09:22:48 +0000
Message-ID: <313087.patch.13072c564d1e@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/13072c564d1eb8ac1df137d3580ec5c5ad4696d0
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/elevenlabs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 4a221f1172d0..d14ad4be333b 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -26,6 +26,9 @@ buildPythonPackage rec {
     websockets
   ];
 
+  pythonImportsCheck = [
+    "elevenlabs"
+  ];
   meta = {
     description = "The official Python API for ElevenLabs Text to Speech.";
     homepage = "https://elevenlabs.io/docs/api-reference/getting-started";
