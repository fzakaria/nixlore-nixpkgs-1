From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Tue, 05 Nov 2024 11:26:42 +0000
Message-ID: <317026.rc1829189392@nixpkgs.nixlore.dev>
In-Reply-To: <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.patch.26a858c1c37c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1829189392
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/config.rs b/pkgs/by-name/in/install-grub-ng/src/config.rs
> @@ -0,0 +1,292 @@
> [...]
> +		      check_tag_name(node, "int", |node| {
> +		      	value(node)?.parse::<$ty>().map_err(|e| eyre!("Invalid int: {e}"))
> +		      })
> +      	}
> +      }
> +    )*
> +  }
> +}

Mixed tabs/spaces

Could you run rustfmt over all your changes?
