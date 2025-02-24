From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] texpresso.tectonic: set version
Date: Mon, 24 Feb 2025 08:57:07 +0000
Message-ID: <384706.patch.7f75c0a0f0ab@nixpkgs.nixlore.dev>
In-Reply-To: <384706@nixpkgs.nixlore.dev>
References: <384706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384706/commits/7f75c0a0f0abd5da0480b8afe54f477cb11ebc90
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texpresso/tectonic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
index 6b9719245327..515fc53cf3cb 100644
--- a/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
+++ b/pkgs/tools/typesetting/tex/texpresso/tectonic.nix
@@ -7,6 +7,7 @@
 tectonic-unwrapped.overrideAttrs (
   finalAttrs: prevAttrs: {
     pname = "texpresso-tonic";
+    version = "0.15.0-unstable-2024-04-19";
     src = fetchFromGitHub {
       owner = "let-def";
       repo = "tectonic";
