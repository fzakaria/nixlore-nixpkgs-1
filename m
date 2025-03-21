From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: 5.1.0 -> 6.0.0
Date: Fri, 21 Mar 2025 18:48:58 +0000
Message-ID: <391922.patch.a4ee7ac4ae3b@nixpkgs.nixlore.dev>
In-Reply-To: <391922@nixpkgs.nixlore.dev>
References: <391922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391922/commits/a4ee7ac4ae3bd777e8f2efc29a6de4c4cdae4cb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhk-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index 6546024e41e0..e889c86b813d 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -12,12 +12,12 @@
 
 let
   pname = "uhk-agent";
-  version = "5.1.0";
+  version = "6.0.0";
 
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-zBDk6eRLMsQVBNuCejstozaxxBboZBhu4X+Ms0buoLU=";
+    sha256 = "sha256-UOW0TkJ+lPOMK38pjSMTrJqVWu/wRPhD7xETBeb0SUc=";
   };
 
   appimageContents = appimageTools.extract {
