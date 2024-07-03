From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Wed, 03 Jul 2024 10:34:08 +0000
Message-ID: <324083.rc1663973204@nixpkgs.nixlore.dev>
In-Reply-To: <324083.patch.e37b07ffba34@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev> <324083.patch.e37b07ffba34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#discussion_r1663973204
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -353,4 +353,6 @@ in
>        ) (attrNames cfg.configs);
>      }
>    );
> +
> +  meta.maintainers =  with lib.maintainers; [ Djabx ];

```suggestion
  meta.maintainers = with lib.maintainers; [ Djabx ];
```
Sorry a space...
