From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tmux: add hxtmdev as maintainer
Date: Sun, 28 Jul 2024 19:22:08 +0000
Message-ID: <330715.patch.da6200c3b64e@nixpkgs.nixlore.dev>
In-Reply-To: <330715@nixpkgs.nixlore.dev>
References: <330715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330715/commits/da6200c3b64e8972b98b57ee6e4f77e9c79bd304
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/tmux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index b4b476a801dd..247b1c7f62df 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -230,4 +230,6 @@ in {
   imports = [
     (lib.mkRenamedOptionModule [ "programs" "tmux" "extraTmuxConf" ] [ "programs" "tmux" "extraConfig" ])
   ];
+
+  meta.maintainers = with lib.maintainers; [ hxtmdev ];
 }
