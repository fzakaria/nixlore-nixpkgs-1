From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: use team for maintainers
Date: Fri, 12 Jul 2024 12:27:40 +0000
Message-ID: <326542.rc1675774361@nixpkgs.nixlore.dev>
In-Reply-To: <326542.rc1675771742@nixpkgs.nixlore.dev>
References: <326542@nixpkgs.nixlore.dev> <326542.rc1675771742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326542#discussion_r1675774361
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -432,4 +432,6 @@ in
>        };
>      };
>    };
> +
> +  meta.maintainers = [ lib.teams.k3s.members ];

Yeah, I need to double check this. It was that way before. But was erroring in nixfmt.
I also need to run tests.
