From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 03:07:39 +0000
Message-ID: <275730.rc1458235944@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1458227888@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1458227888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458235944
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +            type = "doq";
> +          };
> +        };
> +      };
> +
> +      description = ''
> +        Configuration for ctrld, see
> +        <https://github.com/Control-D-Inc/ctrld/blob/release-branch-v${pkgs.ctrld.version}/docs/config.md>

nvm, found the culprit :)

I don't think the benefits of specifying the version surpass those of the docs sandbox. We can probably trust the user to find the correct version of the config themselves, as is being assumed in so many other modules.
