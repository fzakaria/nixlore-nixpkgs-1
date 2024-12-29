From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve COSMIC support on NixOS
Date: Sun, 29 Dec 2024 21:19:42 +0000
Message-ID: <369113.rc1899194655@nixpkgs.nixlore.dev>
In-Reply-To: <369113.patch.4f94299e0a6a@nixpkgs.nixlore.dev>
References: <369113@nixpkgs.nixlore.dev> <369113.patch.4f94299e0a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369113#discussion_r1899194655
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-wallpapers/package.nix b/pkgs/by-name/co/cosmic-wallpapers/package.nix

Please revert the changes to this file, except for the maintainer list update if you want to be added. The current derivation functions as expected and has some improvements over the one in the flake. If you'd like to make specific changes, we can discuss them, but don't blindly paste the code from lily's flake, especially since she explicitly asked for me to rewrite it myself.
