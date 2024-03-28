From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: init at 4.4.1
Date: Thu, 28 Mar 2024 17:09:11 +0000
Message-ID: <298938.rc1543332882@nixpkgs.nixlore.dev>
In-Reply-To: <298938.patch.17d73dc9a13e@nixpkgs.nixlore.dev>
References: <298938@nixpkgs.nixlore.dev> <298938.patch.17d73dc9a13e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298938#discussion_r1543332882
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -0,0 +1,499 @@
> [...]
> +          }
> +        ];
> +      };
> +    };
> +
> +  meta = {
> +    doc = ./davis.md;
> +    maintainers = with lib.maintainers; [ ramblurr ];

```suggestion
    maintainers = with lib.maintainers; [ ramblurr ];
```
Consider syncing to package. (`davis.meta.maintainers`)
