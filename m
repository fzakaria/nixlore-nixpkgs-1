From: "Richard Davis" <davisrichard437@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.abjad: add typing-extensions package dependency
Date: Mon, 13 May 2024 03:49:01 +0000
Message-ID: <311252.patch.5df8b10a196b@nixpkgs.nixlore.dev>
In-Reply-To: <311252@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252/commits/5df8b10a196b1c75adcc079656aae4d9c8cfc407
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed with ModuleNotFoundError, fixing.
---
 pkgs/development/python-modules/abjad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/abjad/default.nix b/pkgs/development/python-modules/abjad/default.nix
index 9ff530afdf74..800fcd5182fc 100644
--- a/pkgs/development/python-modules/abjad/default.nix
+++ b/pkgs/development/python-modules/abjad/default.nix
@@ -8,6 +8,7 @@
   pythonOlder,
   pytestCheckHook,
   lilypond,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,7 @@ buildPythonPackage rec {
     ply
     roman
     uqbar
+    typing-extensions
   ];
 
   buildInputs = [ lilypond ];
