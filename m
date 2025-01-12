From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 12 Jan 2025 16:16:14 +0000
Message-ID: <370444.rc1912485294@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc1912439456@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc1912439456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1912485294
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,195 @@
> [...]
> +                      description = ''
> +                        The generator that produces the file.
> +                        This is the name of another generator.
> +                      '';
> +                      type = lib.types.str;
> +                      default = generator.config.name;
> +                      defaultText = "Name of the generator";
> +                    };

ah yes, this should be internal and readOnly
