From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Sun, 13 Oct 2024 18:22:12 +0000
Message-ID: <347387.r2364968272@nixpkgs.nixlore.dev>
In-Reply-To: <347387@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#pullrequestreview-2364968272
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some derivations still reference mpc-cli. Those should be updated so that Nixpkgs can evaluate with aliases disabled.

```console
$ rg --files-with-matches mpc-cli
nixos/tests/mpd.nix
nixos/modules/services/hardware/triggerhappy.nix
pkgs/top-level/aliases.nix
pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
pkgs/applications/audio/clerk/default.nix
```
