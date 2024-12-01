From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Sun, 01 Dec 2024 20:19:35 +0000
Message-ID: <360236.rc1865003822@nixpkgs.nixlore.dev>
In-Reply-To: <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.patch.dbe6cd859a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1865003822
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "st";
> +    rev = "a7582f96afdee6bf0793cd0d8f84b755fd6aabf6";
> +    hash = "sha256-wohkmDsm26kqFGQKuY6NuBQsifT7nZNgrLqLFsU+Vog=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

`nixfmt 'pkgs/by-name/st/st-snazzy/package.nix'` doesn't like this.
