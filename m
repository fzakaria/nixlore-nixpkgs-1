From: "Julia DeMille" <me@jdemille.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] tmuxPlugins.online-status: unstable-2018-11-30 -> unstable-2018-11-30
Date: Fri, 08 Dec 2023 17:20:14 +0000
Message-ID: <272954.patch.7861bffe17c8@nixpkgs.nixlore.dev>
In-Reply-To: <272954@nixpkgs.nixlore.dev>
References: <272954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272954/commits/7861bffe17c82e9a55294b15905bf7655045a246
X-GitHub-Login: judemille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, there was another commit, on the same day as the currently
posted version, that was not tracked in Nixpkgs, in the
tmux-online-status repo. It feels very weird to bump the rev without
changing the version, but I don't know of any derivation revision number
to bump, so I guess this is how it goes.

Signed-off-by: Julia DeMille <me@jdemille.com>
---
 pkgs/misc/tmux-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index c46dac92dd74..826a0123043b 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -418,8 +418,8 @@ in rec {
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-online-status";
-      rev = "ea86704ced8a20f4a431116aa43f57edcf5a6312";
-      sha256 = "1hy3vg8v2sir865ylpm2r4ip1zgd4wlrf24jbwh16m23qdcvc19r";
+      rev = "82f4fbcaee7ece775f37cf7ed201f9d4beab76b8";
+      hash = "sha256-vsR/OfcXK2YL4VmdVku3XxGbR5exgnbmlPVIQ2LnWBg=";
     };
   };
 
