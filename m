From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emote: add aleksana as maintainer
Date: Wed, 19 Jun 2024 17:02:56 +0000
Message-ID: <321075.patch.aed8340530b2@nixpkgs.nixlore.dev>
In-Reply-To: <321075@nixpkgs.nixlore.dev>
References: <321075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321075/commits/aed8340530b2fd5749275a88d6f6d8bd2e79e1c3
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emote/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/em/emote/package.nix b/pkgs/by-name/em/emote/package.nix
index 1596ba256dc8..1854bc1b1bcc 100644
--- a/pkgs/by-name/em/emote/package.nix
+++ b/pkgs/by-name/em/emote/package.nix
@@ -78,6 +78,7 @@ python3Packages.buildPythonApplication rec {
     maintainers = with maintainers; [
       emilytrau
       SuperSandro2000
+      aleksana
     ];
     platforms = platforms.linux;
   };
