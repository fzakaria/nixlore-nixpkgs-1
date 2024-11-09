From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Another call for Darwin maintainers
Date: Sat, 09 Nov 2024 12:49:16 +0000
Message-ID: <323144.c2466202314@nixpkgs.nixlore.dev>
In-Reply-To: <323144@nixpkgs.nixlore.dev>
References: <323144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323144#issuecomment-2466202314
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to become a Darwin maintainer.

- Have [97 merged PRs](https://github.com/NixOS/nixpkgs/pulls?page=1&q=is%3Apr+author%3Aazuwis+is%3Amerged)
- Create and maintain Darwin only packages: `sketchybar` `blueutil`
- Initial Darwin support for packages: `moonlight-qt`, `MIDIVisualizer`, `sslh`, `zsh-fzf-tab`
- Various Darwin build fixes or improvements: `kitty`, `mpv`, `rtorrent`, `torch`, `soundfile`, `python-rtmidi`, etc.
- Fix pytorch performance problem on aarch64-darwin https://github.com/NixOS/nixpkgs/pull/220017
- Fix the swift Hydra build problem ([broken for 5 months](https://hydra.nixos.org/job/nixpkgs/trunk/swiftPackages.swift-unwrapped.aarch64-darwin/all)), https://github.com/NixOS/nixpkgs/pull/354192

and have been daily using nix+nix-darwin on an `aarch64-darwin` machine since 2021.
