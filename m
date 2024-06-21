From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:35:18 +0000
Message-ID: <298509.c2183419117@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183419117
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have `caddy-latest` package.
> 
> And `caddy` has everything it needs:
> 
> https://github.com/NixOS/nixpkgs/blob/f5afb674ec28f3647113ed7918adf8618de381df/pkgs/by-name/ca/caddy/package.nix#L76
> 
> Result: your `nixpkgs` is out of date, I guess.

I'm using a flake with `nixpkgs/nixos-unstable` as an input.

Moments ago, I ran `nix flake update` then rebuilt.  The warning is still showing.  I'm not sure what to make of that.

Edit:  I'm using caddy as a NixOS module, if that is useful info:  `services.caddy.enable = true;`
