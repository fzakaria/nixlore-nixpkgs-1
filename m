From: "bonds" <bonds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vudials
Date: Thu, 19 Sep 2024 15:48:30 +0000
Message-ID: <330540.c2361390871@nixpkgs.nixlore.dev>
In-Reply-To: <330540@nixpkgs.nixlore.dev>
References: <330540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330540#issuecomment-2361390871
X-GitHub-Login: bonds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got it packaged and working locally:

1. [vudials](https://github.com/bonds/dotfiles/blob/main/.config/nix/nixos/vudials.nix) packages everything (i.e. vuserver and vuclient) into a service for nixos, so you just have to add some lines to your configuration.nix and you're off to the races
2. [vuserver](https://github.com/bonds/dotfiles/blob/main/.config/nix/pkgs/vuserver/default.nix) packages the [VU-Server](https://github.com/SasaKaranovic/VU-Server) repo for nix
3. [vuclient](https://github.com/bonds/dotfiles/blob/main/.config/nix/pkgs/vuclient/default.nix) packages the [monitoring script](https://github.com/bonds/vuclient/blob/main/vuclient) I wrote

Next step is to fork nixpkgs and follow [the directions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) to get a proper PR submitted.
