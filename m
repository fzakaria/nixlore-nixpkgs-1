From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-playground: 1.0.2 -> 1.0.3
Date: Sun, 23 Mar 2025 08:01:34 +0000
Message-ID: <392296.patch.30e06e05b231@nixpkgs.nixlore.dev>
In-Reply-To: <392296@nixpkgs.nixlore.dev>
References: <392296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392296/commits/30e06e05b231e9db7e40e2d293f191243c440269
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-playground/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nix-playground/package.nix b/pkgs/by-name/ni/nix-playground/package.nix
index 28116d8ef445..371cd1598931 100644
--- a/pkgs/by-name/ni/nix-playground/package.nix
+++ b/pkgs/by-name/ni/nix-playground/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nix-playground";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LaunchPlatform";
     repo = "nix-playground";
     tag = version;
-    hash = "sha256-+X21Fub8G7vx+HjuExUojYy7duY5enbakBCxXbOb3GM=";
+    hash = "sha256-WiQlqQHW4RNvk79cs3B6+Tg1STYXj2tq2+Pvu82saxk=";
   };
 
   build-system = with python3.pkgs; [
