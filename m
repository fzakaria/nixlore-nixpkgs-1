From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Tue, 16 Jul 2024 07:15:35 +0000
Message-ID: <327572.c2230189956@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2230189956
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GNOME makes a release twice a year, which includes the releases of packages outside of the `gnome` scope (such as `glib` or `gtk4` or [more](https://github.com/NixOS/nixpkgs/pull/319659#issuecomment-2168078414)). To run GNOME updates, we currently query packages based on update script:
> 
> https://github.com/NixOS/nixpkgs/blob/45eb64faac1a6fb88d5304bd8f7e8d9e9a4dd442/maintainers/scripts/update.nix#L166-L166

So the goal is to be able to run `nix-shell maintainers/scripts/update.nix` (with a certain argument) upon the gnome packages that need to go through the staging -> staging-next -> master cycle, and then once that finishes to run `nix-shell maintainers/scripts/update.nix` again for the rest of the gnome packages?
