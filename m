From: "westpain" <homicide@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] materialgram: 5.7.0.1 -> 5.9.0.1
Date: Tue, 24 Dec 2024 12:43:50 +0000
Message-ID: <367903.patch.ab4d78146739@nixpkgs.nixlore.dev>
In-Reply-To: <367903@nixpkgs.nixlore.dev>
References: <367903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367903/commits/ab4d78146739112d161b1e8fab7086d2e93bb920
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 651a60bb4b00..419b635f6832 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.7.0.1";
+      version = "5.9.0.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-YdLUwXMATla64KSYnXLXwLl0KktNoB/IuHIIY44R1VY=";
+        hash = "sha256-QmXwO8Dn+ATWGwN5smxOB2kxmJZETSMbqwFoR0t3luc=";
         fetchSubmodules = true;
       };
 
@@ -32,6 +32,7 @@ telegram-desktop.override {
         maintainers = with lib.maintainers; [
           oluceps
           aleksana
+          stellessia
         ];
         mainProgram = "materialgram";
       };
