From: "stellessia" <homicide@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 5.9.0.1 -> 5.10.3.1
Date: Sun, 19 Jan 2025 00:01:05 +0000
Message-ID: <374910.patch.af03e623d456@nixpkgs.nixlore.dev>
In-Reply-To: <374910@nixpkgs.nixlore.dev>
References: <374910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374910/commits/af03e623d456693387c4bd53410b500ea93a937e
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 419b635f6832..e7aa414e3e3c 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.9.0.1";
+      version = "5.10.3.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-QmXwO8Dn+ATWGwN5smxOB2kxmJZETSMbqwFoR0t3luc=";
+        hash = "sha256-vnsQHvBQLc5ZCeGDW3msAPNHgWB7llgEIraNpdb/Fks=";
         fetchSubmodules = true;
       };
 
