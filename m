From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: remove broken link to reamote-server
Date: Sun, 08 Sep 2024 21:42:57 +0000
Message-ID: <340604.patch.d81e45ced70f@nixpkgs.nixlore.dev>
In-Reply-To: <340604@nixpkgs.nixlore.dev>
References: <340604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340604/commits/d81e45ced70fe8eabb91f50ee022449098e26821
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ReaMote no longer exists in REAPER 7
---
 pkgs/applications/audio/reaper/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 4eae7ae4c2e3..da26c1570567 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -92,7 +92,6 @@ stdenv.mkDerivation rec {
 
     mkdir $out/bin
     ln -s $out/opt/REAPER/reaper $out/bin/
-    ln -s $out/opt/REAPER/reamote-server $out/bin/
 
     runHook postInstall
   '';
