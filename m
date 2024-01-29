From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] discord-development: 0.0.8 -> 0.0.11
Date: Mon, 29 Jan 2024 06:58:08 +0000
Message-ID: <284705.patch.24fa3afd1ffc@nixpkgs.nixlore.dev>
In-Reply-To: <284705@nixpkgs.nixlore.dev>
References: <284705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284705/commits/24fa3afd1ffc1a092389916f64bf90a100246766
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8526128f43c94a3010c15ed0f9878f280bd94d64)
---
 .../networking/instant-messengers/discord/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index d31b3a4c3f86..9ee146fda691 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -5,7 +5,7 @@ let
       stable = "0.0.41";
       ptb = "0.0.66";
       canary = "0.0.257";
-      development = "0.0.8";
+      development = "0.0.11";
     } else {
       stable = "0.0.291";
       ptb = "0.0.94";
@@ -29,7 +29,7 @@ let
       };
       development = fetchurl {
         url = "https://dl-development.discordapp.net/apps/linux/${version}/discord-development-${version}.tar.gz";
-        hash = "sha256-FD0qozLyNMPVpdD42A/pziwX7tKP3/9mFDIqdf4lopE=";
+        hash = "sha256-bN77yfmz/W3ohSKHV4pwnKEET6yi3p29ZfqH1BvFqXs=";
       };
     };
     x86_64-darwin = {
