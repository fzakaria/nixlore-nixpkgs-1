From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Thu, 21 Nov 2024 17:19:50 +0000
Message-ID: <357946.rc1852562549@nixpkgs.nixlore.dev>
In-Reply-To: <357946.r2452167223@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.r2452167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1852562549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -833,6 +833,15 @@ with lib.maintainers;
> [...]
> +    members = [
> +      nimish-ks
> +      rohan-chaturvedi
> +    ];
> +    scope = "Maintain the Phase secrets management platfrom packages and assets.";
> +    shortName = "Phase";
> +  };
> +

```suggestion
```
