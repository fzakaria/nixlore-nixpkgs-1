From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logpipe: init at 0.0.5
Date: Sat, 26 Oct 2024 19:38:02 +0000
Message-ID: <304596.rc1817917839@nixpkgs.nixlore.dev>
In-Reply-To: <304596.rc1817878650@nixpkgs.nixlore.dev>
References: <304596@nixpkgs.nixlore.dev> <304596.rc1817878650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304596#discussion_r1817917839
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

What I meant was to generate one and just add your own generated `package-lock.json` next to the `package.nix`
