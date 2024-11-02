From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flaresolverr package and module do not work
Date: Sat, 02 Nov 2024 15:03:00 +0000
Message-ID: <332776.c2453016978@nixpkgs.nixlore.dev>
In-Reply-To: <332776@nixpkgs.nixlore.dev>
References: <332776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332776#issuecomment-2453016978
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ostrolucky Unfortunately, there is no easy way to "pin" it in `nixpkgs`. One would have to maintain a derivation for an older version of the browser. You can [pin](https://wiki.nixos.org/wiki/Flakes#Importing_packages_from_multiple_nixpkgs_branches) `nixpkgs` itself in your flake, though, and pull `chromium` from there.
