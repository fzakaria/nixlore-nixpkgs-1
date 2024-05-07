From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Tue, 07 May 2024 19:41:05 +0000
Message-ID: <309886.c2099168642@nixpkgs.nixlore.dev>
In-Reply-To: <309886@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#issuecomment-2099168642
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR and great job! 

After applying the requested changes, please run:

`nix-shell -p nixfmt-rfc-style --run "nixfmt pkgs/by-name/bo/bombsquad/package.nix"`

Or, if you have the experimental commands enabled ([see the Nix manual](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix)), you can run:

`nix run nixpkgs#nixfmt-rfc-style -- pkgs/by-name/bo/bombsquad/package.nix`

This will format your code to comply with RFC 0166
