From: "Nikolai Schimke" <nikolais@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juce: 7.0.10 -> 7.0.11
Date: Tue, 09 Apr 2024 18:17:44 +0000
Message-ID: <302894.patch.848c6916062f@nixpkgs.nixlore.dev>
In-Reply-To: <302894@nixpkgs.nixlore.dev>
References: <302894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302894/commits/848c6916062f10fcd298d93d530ae7cdf427584a
X-GitHub-Login: NikolaiSch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/juce/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
index 4eeae4e36673..0899a948019e 100644
--- a/pkgs/development/misc/juce/default.nix
+++ b/pkgs/development/misc/juce/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "juce";
-  version = "7.0.10";
+  version = "7.0.11";
 
   src = fetchFromGitHub {
     owner = "juce-framework";
     repo = "juce";
     rev = finalAttrs.version;
-    hash = "sha256-CAHhHPTUvIyDOh2CdvNmw26HfoWWtbqRRiR+3Ky4GYA=";
+    hash = "sha256-XFC+MYxUE3NatM2oYykiPJtiQLy33JD64VZFfZS2Tas=";
   };
 
   patches = [
