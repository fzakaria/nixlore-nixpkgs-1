From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-theme: don't litter /
Date: Sat, 05 Apr 2025 23:18:42 +0000
Message-ID: <373314.c2781129067@nixpkgs.nixlore.dev>
In-Reply-To: <373314@nixpkgs.nixlore.dev>
References: <373314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373314#issuecomment-2781129067
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moves the output files from `$out/` to `$out/share/alacritty-theme/`
> Without this, `~/.nix-profile/` is filled with alacritty-theme files when using alacritty-theme from home-manager.

I'm not sure what you were doing, as this wasn't occuring in my setup; I suppose you were adding the drv to `home.packages`?
If so, that's not the intended way to use it (see https://github.com/nix-community/home-manager/pull/5238)

In any case, that's fine given the HM maintainers updated the path before merging my PR, and this is a sensible change anyhow.  Thanks!
