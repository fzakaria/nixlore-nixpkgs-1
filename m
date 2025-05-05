From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/54] configuration-hackage2nix: add missing keep-sorted annotations
Date: Mon, 05 May 2025 12:40:53 +0000
Message-ID: <404362.patch.58c261918459@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362/commits/58c261918459cb6efd42c4cc575597a2ea99a831
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4792b0a7c299..cff92c1d4fae 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -791,7 +791,9 @@ unsupported-platforms:
   xmonad-volume:                                [ platforms.darwin ]
   xnobar:                                       [ platforms.darwin ]
   kmonad:                                       [ platforms.darwin ]
+# keep-sorted end
 
+# keep-sorted start skip_lines=1 case=no
 supported-platforms:
   AWin32Console:                                [ platforms.windows ]
   alsa-mixer:                                   [ platforms.linux ]
