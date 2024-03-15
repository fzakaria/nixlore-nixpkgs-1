From: "ndom91" <yo@ndo.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tmux-plugins.tmux-window-name: update description
Date: Fri, 15 Mar 2024 15:30:45 +0000
Message-ID: <296174.patch.ef9bed19d2b5@nixpkgs.nixlore.dev>
In-Reply-To: <296174@nixpkgs.nixlore.dev>
References: <296174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296174/commits/ef9bed19d2b5a64fe4d944cea0c7febd56bf3d3f
X-GitHub-Login: ndom91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 161ac46bfa21..e40bc7593001 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1236,7 +1236,7 @@ in
     '';
     meta = with lib; {
       homepage = "https://github.com/ofirgall/tmux-window-name";
-      description = "A plugin to name your tmux windows smartly, like IDE's";
+      description = "Tmux plugin to name your windows smartly, like IDE's";
       license = licenses.mit;
       platforms = platforms.unix;
       maintainers = with maintainers; [ ndom91 ];
