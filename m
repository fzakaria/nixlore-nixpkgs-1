From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm: 0.19.1 -> 0.20
Date: Thu, 23 Jan 2025 15:29:36 +0000
Message-ID: <376155.patch.03615e844d42@nixpkgs.nixlore.dev>
In-Reply-To: <376155@nixpkgs.nixlore.dev>
References: <376155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376155/commits/03615e844d42f4bf1cd82459ce7ac5d0851079db
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simonw/llm/compare/refs/tags/0.19.1...0.20

Changelog: https://github.com/simonw/llm/releases/tag/0.20
---
 pkgs/development/python-modules/llm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index ffde0ee1cc3f..b74cd1c46014 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -22,7 +22,7 @@
 let
   llm = buildPythonPackage rec {
     pname = "llm";
-    version = "0.19.1";
+    version = "0.20";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -33,7 +33,7 @@ let
       owner = "simonw";
       repo = "llm";
       tag = version;
-      hash = "sha256-MMqlcKSvBAdM6Xfz3MQTIbCfWEqzVeCPzuJJzFVpxb4=";
+      hash = "sha256-nNwhsdix65i19f7JHvSLydDufP7nAUjV1YYQspsHT8s=";
     };
 
     patches = [ ./001-disable-install-uninstall-commands.patch ];
