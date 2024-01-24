From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Wed, 24 Jan 2024 12:11:22 +0000
Message-ID: <283447.c1908005648@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1908005648
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GitHub ate my comment on the change, so I'll post it here.
> 
> > I think the separation [between environment and environmentFile] makes sense.
> 
> Does it, though? I think I'd be pretty confused as a user if I saw both of these options. It would not at all be obvious to me that you're supposed to use both, one for secrets and one for other options. I'd also be wondering how the two options merge.

Perhaps some of that can be alleviated using documentation?

Also, I will note that there is [plenty](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=virtualisation.oci-containers.containers.%3Cname%3E.env) [of](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.vaultwarden.environmen) [precedence](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.lldap.env) [for](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.garage) [this](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.mastodon.extra).
