From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kzones: 0.8 -> 0.9
Date: Wed, 11 Sep 2024 15:01:44 +0000
Message-ID: <341207.patch.12aadad5dc19@nixpkgs.nixlore.dev>
In-Reply-To: <341207@nixpkgs.nixlore.dev>
References: <341207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341207/commits/12aadad5dc192d10bc03fe3ae8f0b6f1342394b4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gerritdevriese/kzones/compare/v0.8...v0.9
---
 pkgs/kde/third-party/kzones/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/third-party/kzones/default.nix b/pkgs/kde/third-party/kzones/default.nix
index a53d88af099a..de2ff39b311b 100644
--- a/pkgs/kde/third-party/kzones/default.nix
+++ b/pkgs/kde/third-party/kzones/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kzones";
-  version = "0.8";
+  version = "0.9";
 
   src = fetchFromGitHub {
     owner = "gerritdevriese";
     repo = "kzones";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6cZJEcvynlP9nXyBKRst8Bca0d8Mh51ft7ocRrgCV7w=";
+    hash = "sha256-xqTQiL+7T6p+Y86eC5InAk6waYoM82iFoLflkN6/dG8=";
   };
 
   nativeBuildInputs = [
