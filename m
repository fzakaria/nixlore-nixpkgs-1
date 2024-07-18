From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing fish and atuin via Nix on macOS - unknown command error when starting fish or running any commands
Date: Thu, 18 Jul 2024 02:15:18 +0000
Message-ID: <327750.c2235162506@nixpkgs.nixlore.dev>
In-Reply-To: <327750@nixpkgs.nixlore.dev>
References: <327750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327750#issuecomment-2235162506
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so is the idea that I somehow source the `/nix/var/nix/profiles/default/etc/profile.d/nix.fish` file? (Out of curiosity - what puts that file there, and manages that file?)

yep! exactly. :) I do this [explicitly](https://codeberg.org/adamcstephens/dotfiles/src/commit/e14f35f6e9a9cb9174016948c512c0db364e0dec/apps/fish/init.fish#L10-L12) in my config. 

I suspect that the profile `/nix/var/nix/profiles/default/` comes from the installer based on its contents (just nix).
