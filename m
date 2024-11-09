From: "caperren" <caperren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: 0.20.0 -> 0.20.1
Date: Sat, 09 Nov 2024 22:42:25 +0000
Message-ID: <354593.c2466486896@nixpkgs.nixlore.dev>
In-Reply-To: <354593@nixpkgs.nixlore.dev>
References: <354593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354593#issuecomment-2466486896
X-GitHub-Login: caperren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this PR is open, do you mind updating this package to support automatic updates in the future? You will need to add the pass through script, which should look like this
> 
> ```nix
> passthru = {
>   updateScript = nix-update-script { };
> };
> ```
> 
> You will also need to add `nix-update-script` as an input. See https://github.com/NixOS/nixpkgs/blob/f3cced0b682e40e2950ea9248119cece285d1b93/pkgs/by-name/ry/rye/package.nix as an example.

Yep, can do!
