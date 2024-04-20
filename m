From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] CODEOWNERS: Add self to nixos-rebuild
Date: Sat, 20 Apr 2024 22:14:20 +0000
Message-ID: <305639.patch.6ead030765f7@nixpkgs.nixlore.dev>
In-Reply-To: <305639@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639/commits/6ead030765f7bd258cd67f64eeadf70ab1001404
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be notified on changes, so that I can ~~nag about~~ ensure the
bash completions don't drift apart from the implementation.

I will try to keep in mind that the manpage needs to be synced at the
same time.
---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index aff7aee0f797..cd58c00dd84c 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -117,6 +117,9 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @ma27
 /nixos/modules/installer/cd-dvd/            @samueldr
 /nixos/modules/installer/sd-card/           @samueldr
 
+# nixos-rebuild command
+pkgs/os-specific/linux/nixos-rebuild/ @samueldr # Mainly for bash completion
+
 # Updaters
 ## update.nix
 /maintainers/scripts/update.nix   @jtojnar
