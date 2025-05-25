From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate various Python packages pinned to pre-2020 unstable commits
Date: Sun, 25 May 2025 20:06:35 +0000
Message-ID: <410837.c2908055238@nixpkgs.nixlore.dev>
In-Reply-To: <410837@nixpkgs.nixlore.dev>
References: <410837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410837#issuecomment-2908055238
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python3Packages.percol`: pinned rev is the latest. Not used by any other packages. [@k0ral](https://github.com/k0ral) is the maintainer. (Please check in here if you're using this.)

As a matter of fact:
- I'm not using `percol` anymore, so I personally won't miss it should you remove it from nixpkgs
- although the project hasn't got any love for the past 6 years, it is still very much functional (as far as I've checked)

The [commit history](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/development/python-modules/percol/default.nix) suggests that the derivation's version got upgraded by several people other than me, so there might still be users of that derivation.
