From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alacritty-theme`: `passthru.updateScript` is incorrect
Date: Thu, 25 Apr 2024 09:46:12 +0000
Message-ID: <306718.c2076789748@nixpkgs.nixlore.dev>
In-Reply-To: <306718@nixpkgs.nixlore.dev>
References: <306718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306718#issuecomment-2076789748
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When executing the update script manually using `nix-update --version=branch alacritty-theme`, the version attribute remains incorrectly set to `yaml-unstable-2024-04-24`. According to the documentation, this command should update unstable packages to the latest commit of the default branch:
> To update an unstable package to the latest commit of the default branch:
> ```$ nix-update --version=branch nixpkgs-review```

Given that `yaml` is the [singular tag](https://github.com/alacritty/alacritty-theme/tags) of `alacritty-theme`, it appears there might be an issue within `nix-update`.
