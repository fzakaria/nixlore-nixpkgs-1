From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion about the use of `sudo` and `--use-remote-sudo` with `nixos-rebuild` (`switch`)
Date: Sun, 13 Jul 2025 10:48:55 +0000
Message-ID: <381814.c3066963936@nixpkgs.nixlore.dev>
In-Reply-To: <381814@nixpkgs.nixlore.dev>
References: <381814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381814#issuecomment-3066963936
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but also during the derivation build I think it will not work correctly since it will run `nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel`

~~Huh... I set up a VM and this seems to work even if the user has no channels. Can anyone confirm to me that if the channel is not found in the current user it looks at the root channels instead?~~

Edit: forgot about `NIX_PATH` 🤦. Nevermind what I said above.
