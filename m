From: =?utf-8?q?=E3=83=81=E3=83=A3=E3=82=AD=E3=83=96=E3=83=BB=E3=83=81=E3=83=A3?= =?utf-8?q?=E3=83=A0=E3=82=B9?= <41765106+chakibchemso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add unity 6 editor dependencies
Date: Thu, 03 Oct 2024 15:00:29 +0000
Message-ID: <346184.patch.4521df44aae6@nixpkgs.nixlore.dev>
In-Reply-To: <346184@nixpkgs.nixlore.dev>
References: <346184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346184/commits/4521df44aae6f762c5dff7d74e63b3bf1b6e33b4
X-GitHub-Login: chakibchemso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added: [ harfbuzz ]
- fixes: #346038
---
 pkgs/development/tools/unityhub/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 893f476df63e..c18c8b60f6d0 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -97,6 +97,9 @@ stdenv.mkDerivation rec {
       xorg.libXrender
       gnome2.GConf
       libcap
+
+      # Unity Editor 6000 specific dependencies
+      harfbuzz
     ] ++ extraLibs pkgs;
   };
 
