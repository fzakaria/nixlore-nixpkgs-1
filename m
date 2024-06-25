From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flake.nix
Date: Tue, 25 Jun 2024 17:53:32 +0000
Message-ID: <322451.c2189617571@nixpkgs.nixlore.dev>
In-Reply-To: <322451@nixpkgs.nixlore.dev>
References: <322451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322451#issuecomment-2189617571
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nixos-rebuild dry-build --option experimental-features "flakes nix-command" --flake github:mem101296/NixOS-dotfiles#unus
```

seems to work fine on my end. I'm still leaning towards something being broken in your store
