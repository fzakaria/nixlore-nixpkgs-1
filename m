From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox module won't evaluate in recent nixos-unstable
Date: Fri, 19 Jan 2024 01:47:45 +0000
Message-ID: <281680.c1899505528@nixpkgs.nixlore.dev>
In-Reply-To: <281680@nixpkgs.nixlore.dev>
References: <281680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281680#issuecomment-1899505528
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing these packages have in common seems to be that they use `callPackages` to pull in a few different versions into `all-packages.nix`. It seems like something changed about `callPackages` recently.
