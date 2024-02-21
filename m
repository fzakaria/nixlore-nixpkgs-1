From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] credo: remove extraneous `color_prompt` variable
Date: Wed, 21 Feb 2024 15:07:14 +0000
Message-ID: <290445.patch.d4118b06cc98@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/d4118b06cc9861436c8ffa985745d56f55c6a2cf
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/credo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
index bfda8bfbe7c4..be8641ad68db 100644
--- a/pkgs/development/beam-modules/credo/default.nix
+++ b/pkgs/development/beam-modules/credo/default.nix
@@ -43,8 +43,7 @@ beamPackages.mixRelease rec {
   preFixup = ''
     wrapProgram $out/bin/credo \
       --suffix PATH : ${lib.makeBinPath [ elixir ]} \
-      --set MIX_REBAR3 ${rebar3}/bin/rebar3 \
-      --set color_prompt yes
+      --set MIX_REBAR3 ${rebar3}/bin/rebar3
   '';
 
   meta = with lib; {
