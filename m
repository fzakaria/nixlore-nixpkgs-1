From: "Manse" <122305437+PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] README: Updated dead link for nix channel
Date: Tue, 04 Feb 2025 03:13:32 +0000
Message-ID: <379247.patch.da51648697d6@nixpkgs.nixlore.dev>
In-Reply-To: <379247@nixpkgs.nixlore.dev>
References: <379247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379247/commits/da51648697d687063fcaffeb6afb1f57e0e1cfc3
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old link from the manual lead to a dead page.

The new link leads to the nix-channel command on the manual.
However it would also be reasonable for it to lead to the wiki[1] entry on nix channels, or on the channels section of the FAQ[2], however the ladder option already leads to the nix-channel command manual entry "for more information".

[1]: https://nixos.wiki/wiki/Nix_channels
[2]: https://nix.dev/concepts/faq#channel-branches
---
 README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/README.md b/README.md
index 7a87ec45361b..b172c3de767b 100644
--- a/README.md
+++ b/README.md
@@ -59,7 +59,7 @@ system, [Hydra](https://hydra.nixos.org/).
 Artifacts successfully built with Hydra are published to cache at
 https://cache.nixos.org/. When successful build and test criteria are
 met, the Nixpkgs expressions are distributed via [Nix
-channels](https://nixos.org/manual/nix/stable/package-management/channels.html).
+channels](https://nix.dev/manual/nix/2.24/command-ref/nix-channel.html).
 
 # Contributing
 
