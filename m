From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.ush: 3.1.0 -> 4.1.0
Date: Mon, 04 Nov 2024 13:53:52 +0000
Message-ID: <353647.patch.0376c8fc98e1@nixpkgs.nixlore.dev>
In-Reply-To: <353647@nixpkgs.nixlore.dev>
References: <353647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353647/commits/0376c8fc98e1e9a46824ced4573567524182a5a8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tarruda/python-ush/compare/3.1.0...4.1.0
---
 pkgs/development/python-modules/ush/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ush/default.nix b/pkgs/development/python-modules/ush/default.nix
index 3b4cd7a0bd23..ac11157cfaa1 100644
--- a/pkgs/development/python-modules/ush/default.nix
+++ b/pkgs/development/python-modules/ush/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ush";
-  version = "3.1.0";
+  version = "4.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "tarruda";
     repo = "python-ush";
     rev = version;
-    hash = "sha256-eL3vG3yS02enbLYorKvvYKbju9HInffUhrZgkodwhvo=";
+    hash = "sha256-a6ICbd8647DRtuHl2vs64bsChUjlpuWHV1ipBdFA600=";
   };
 
   nativeCheckInputs = [
