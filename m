From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Don't search for config when using list-generations
Date: Tue, 23 Apr 2024 18:04:07 +0000
Message-ID: <302267.c2073059453@nixpkgs.nixlore.dev>
In-Reply-To: <302267@nixpkgs.nixlore.dev>
References: <302267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302267#issuecomment-2073059453
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear, @doronbehar: how would you normally use `nixos-rebuild switch` here?

I always have to use the `--flake` argument.

> The point is that you don't need to search `NIX_PATH` / know where the config is located if you're just listing generations

And yes I agree with this. The current title, "nixos-rebuild: Don't search for config when using list-generations" is better IMO.
