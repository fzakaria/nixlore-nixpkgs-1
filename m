From: "bonds" <bonds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vudials
Date: Mon, 16 Sep 2024 20:03:45 +0000
Message-ID: <330540.c2353808696@nixpkgs.nixlore.dev>
In-Reply-To: <330540@nixpkgs.nixlore.dev>
References: <330540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330540#issuecomment-2353808696
X-GitHub-Login: bonds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got vudials working as [a nix package](https://github.com/bonds/dotfiles/blob/main/.config/nix/pkgs/vuserver/default.nix) now. And then that's wrapped in a [nixos service](https://github.com/bonds/dotfiles/blob/main/.config/nix/nixos/vuserver.nix) to make it easy to get running. Then there are [a few lines](https://github.com/bonds/dotfiles/blob/main/.config/nix/nixos/vuserver.nix) in my configuration.nix to install the stuff and enable the service.

Next I need to:

* move my api key to a secrets manager and rotate it since its public now ;)
* refactor the monitoring script so it can be configured without coding
