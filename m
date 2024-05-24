From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tokio-console: set buildAndTestSubdir
Date: Fri, 24 May 2024 00:17:59 +0000
Message-ID: <314132.patch.814c20956308@nixpkgs.nixlore.dev>
In-Reply-To: <314132@nixpkgs.nixlore.dev>
References: <314132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314132/commits/814c20956308e52b446c80c3e282c2f325b7066c
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tokio-console/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
index c37bf85de975..c86aa4b5d0f3 100644
--- a/pkgs/development/tools/tokio-console/default.nix
+++ b/pkgs/development/tools/tokio-console/default.nix
@@ -18,6 +18,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-86KQpRpYSCQs6SUeG0HV26b58x/QUyovoL+5fg8JCOI=";
 
+  buildAndTestSubdir = "tokio-console";
+
   nativeBuildInputs = [
     installShellFiles
     protobuf
