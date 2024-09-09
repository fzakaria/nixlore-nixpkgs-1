From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove unused line
Date: Mon, 09 Sep 2024 08:40:17 +0000
Message-ID: <340717.patch.5c5657045c67@nixpkgs.nixlore.dev>
In-Reply-To: <340717@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717/commits/5c5657045c670b47b44e21f1359de6b049970f2c
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/development/python-modules/gpt4all/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
index c88dd25dbe7b..d58e54eb6f12 100644
--- a/pkgs/development/python-modules/gpt4all/default.nix
+++ b/pkgs/development/python-modules/gpt4all/default.nix
@@ -7,7 +7,6 @@
   tqdm,
   typing-extensions,
   pythonOlder,
-  pytestCheckHook,
   setuptools,
 }:
 let
