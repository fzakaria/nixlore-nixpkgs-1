From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS ISO: attribute python missing
Date: Sun, 22 Jun 2025 17:14:17 +0000
Message-ID: <418878.c2994329911@nixpkgs.nixlore.dev>
In-Reply-To: <418878@nixpkgs.nixlore.dev>
References: <418878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418878#issuecomment-2994329911
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Share your code otherwise we can't really investigate anything.

EDIT: if you mean https://github.com/DADA30000/dotfiles/blob/main/machines/iso/configuration.nix, then I think I can't repro your issue.

```sh
nix flake update
nix eval .#nixosConfigurations.iso.config.system.build.isoImage
```

in a local clone of that repo does not produce any errors for me.
