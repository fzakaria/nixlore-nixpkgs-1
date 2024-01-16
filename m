From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Tue, 16 Jan 2024 00:25:38 +0000
Message-ID: <275730.rc1452818650@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1452818650
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,78 @@
> [...]
> +            type = "doq";
> +          };
> +        };
> +      };
> +
> +      description = ''
> +        Configuration for ctrld, see
> +        <link xlink:href="https://github.com/Control-D-Inc/ctrld/blob/release-branch-v${pkgs.ctrld.version}/docs/config.md">

It's commonmark now
```suggestion
        <https://github.com/Control-D-Inc/ctrld/blob/release-branch-v${pkgs.ctrld.version}/docs/config.md>
```
