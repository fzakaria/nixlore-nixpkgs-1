From: =?utf-8?q?Yann_B=C3=BCchau?= <nobodyinperson@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamviewer: Update download url
Date: Thu, 10 Oct 2024 22:36:55 +0000
Message-ID: <347813.patch.6526f72148cb@nixpkgs.nixlore.dev>
In-Reply-To: <347813@nixpkgs.nixlore.dev>
References: <347813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347813/commits/6526f72148cb43461f20e858a205ab6ba7f51ade
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the Teamviewer company has changed their download links.

(cherry picked from commit 1e77c1c6b03a1cb00c983eaab93457d74875183a)
---
 pkgs/applications/networking/remote/teamviewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index edebb6859193..c88f380961de 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -30,7 +30,7 @@ mkDerivation rec {
 
   src =
     let
-       base_url = "https://dl.tvcdn.de/download/linux/version_${lib.versions.major version}x";
+       base_url = "https://dl.teamviewer.com/download/linux/version_${lib.versions.major version}x";
     in
       {
        x86_64-linux = fetchurl {
