From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Wed, 04 Dec 2024 19:49:41 +0000
Message-ID: <360140.rc1870192818@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1870192818
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -205,42 +213,86 @@ in {
> [...]
> +            User = mfsUser;
> +            Group = mfsUser;
> +            WorkingDirectory = "/var/lib/mfs";
> +          };
> +        };
> +      })
> +    ];
> +  };

Maybe add yourself ass an maintainer, by adding something like this, (see below) and to the `maintainers/maintainer-list.nix` file.
```
  meta = {
    maintainers = with lib.maintainers; [ _YOUR_USERNAME  ];
  };
  ```
