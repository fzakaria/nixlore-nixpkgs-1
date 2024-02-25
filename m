From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] river-filtile: init at 1.2.1
Date: Sun, 25 Feb 2024 18:38:07 +0000
Message-ID: <291392.c1963024403@nixpkgs.nixlore.dev>
In-Reply-To: <291392@nixpkgs.nixlore.dev>
References: <291392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291392#issuecomment-1963024403
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Have you tried to run this package?
>
> Yeah, I ran it with nix-build and then ran the resulting binary. Couldn't find any docs on how to do it purely with the code written, so I did it with `with import <nixpkgs> {};` instead. But at least one guide I found recommended that strategy...

If your package is included into `pkgs/top-level/all-packages.nix` then you can run `nix run .#river-filtile`. You also need flakes enabled.
