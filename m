From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS ISO: attribute python missing
Date: Sun, 22 Jun 2025 19:38:52 +0000
Message-ID: <418878.c2994399455@nixpkgs.nixlore.dev>
In-Reply-To: <418878@nixpkgs.nixlore.dev>
References: <418878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418878#issuecomment-2994399455
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Share your code otherwise we can't really investigate anything.
> 
> EDIT: if you mean https://github.com/DADA30000/dotfiles/blob/main/machines/iso/configuration.nix, then I think I can't repro your issue.
> 
> nix flake update
> nix eval .#nixosConfigurations.iso.config.system.build.isoImage
> 
> in a local clone of that repo does not produce any errors for me.

nvm it was because of (now commented) overlay, I forgot to close the issue, sorry
Although it's interesting why it brokes stuff now
