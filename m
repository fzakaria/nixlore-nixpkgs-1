From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logpipe: init at 0.0.5
Date: Sat, 26 Oct 2024 16:10:23 +0000
Message-ID: <304596.rc1817878650@nixpkgs.nixlore.dev>
In-Reply-To: <304596.patch.9e77f8c28903@nixpkgs.nixlore.dev>
References: <304596@nixpkgs.nixlore.dev> <304596.patch.9e77f8c28903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304596#discussion_r1817878650
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logpipe/package.nix b/pkgs/by-name/lo/logpipe/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        inherit version name;
> +        license = "MIT";
> +        bin = {
> +          "${pname}" = "index.mjs";
> +        };
> +      };
> +    };
> +  };

I think it would be better to generate this lockfile yourself and add it to the tree.
