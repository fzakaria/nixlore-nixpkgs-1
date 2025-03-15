From: "Rachel Podya" <homicide@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 5.11.1.1 -> 5.12.5.1
Date: Sat, 15 Mar 2025 13:04:37 +0000
Message-ID: <390127.patch.f359ba1df689@nixpkgs.nixlore.dev>
In-Reply-To: <390127@nixpkgs.nixlore.dev>
References: <390127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390127/commits/f359ba1df689868371bccbe781aef57c50193d7f
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 75be65d5fcab..11263148c813 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.11.1.1";
+      version = "5.12.5.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-vloirkfA+BXTOSMgg7epcn5CM798HI3ATQHCf/i99TE=";
+        hash = "sha256-l6pVqmz8rfNhta2nCJISLl/nZqoSDBD3QrskmmhoQM4=";
         fetchSubmodules = true;
       };
 
