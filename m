From: "Kaeeraa" <kaeeraa@nebula-nook.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: 5.12.3 -> 5.14.3
Date: Thu, 22 May 2025 18:48:32 +0000
Message-ID: <409854.patch.184f19a7e8e1@nixpkgs.nixlore.dev>
In-Reply-To: <409854@nixpkgs.nixlore.dev>
References: <409854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409854/commits/184f19a7e8e145d5a537fb34ed256321b350888e
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index fcc983e3ab73..8374b8407a40 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -13,13 +13,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "5.12.3";
+      version = "5.14.3";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-Zjik+9J0YtabVW1VEkJr/Bl3SIakVQ8EiTLYm28rEIk=";
+        hash = "sha256-cirUnGtjEc8aQzXH0r5kVhobEqf63eoZ17Gg99e+FCQ=";
         fetchSubmodules = true;
       };
 
