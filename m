From: "Ivan Kovnatsky" <75213+ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/development/python-modules/elevenlabs/default.nix
Date: Mon, 20 May 2024 09:22:45 +0000
Message-ID: <313087.patch.8b3dc09fa9a9@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087/commits/8b3dc09fa9a95921de8e08b88daabc5e12ccaaa0
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/elevenlabs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 92348f934a88..6977822e193a 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -1,7 +1,6 @@
 { buildPythonPackage
 , fetchPypi
 , lib
-, python3
 }:
 
 buildPythonPackage rec {
