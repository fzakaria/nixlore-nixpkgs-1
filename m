From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/display-managers: drop strictDeps for account-service-util
Date: Fri, 11 Dec 2026 16:43:21 +0000
Message-ID: <600901.patch.1e0898988876@nixpkgs.nixlore.dev>
In-Reply-To: <600901@nixpkgs.nixlore.dev>
References: <600901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600901/commits/1e0898988876eefc54d24abcef6ad6b38ccfdd11
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enabled by default for Python packages
---
 .../services/x11/display-managers/account-service-util.nix      | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/account-service-util.nix b/nixos/modules/services/x11/display-managers/account-service-util.nix
index c6396e66a7f9..247b4f971c01 100644
--- a/nixos/modules/services/x11/display-managers/account-service-util.nix
+++ b/nixos/modules/services/x11/display-managers/account-service-util.nix
@@ -16,8 +16,6 @@ python3.pkgs.buildPythonApplication {
 
   dontUnpack = true;
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     wrapGAppsNoGuiHook
     gobject-introspection
