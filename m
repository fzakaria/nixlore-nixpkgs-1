From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: 1.5.0 -> 1.6.0
Date: Tue, 30 Apr 2024 08:42:13 +0000
Message-ID: <306546.rc1584373819@nixpkgs.nixlore.dev>
In-Reply-To: <306546.rc1578418144@nixpkgs.nixlore.dev>
References: <306546@nixpkgs.nixlore.dev> <306546.rc1578418144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306546#discussion_r1584373819
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-ci/0Ksmi0uNHIvpZlihWvGeNabzmk+k3fUeuMDVpFeE=";
> +    sha256 = "sha256-UZ6WoUZcnqN9k277ikix91UTnqQsUgZW69vbSNNbyHU=";
>    };
>  
> -  cargoHash = "sha256-IzgVF6SHJjOB48VehQ5taD5iWQXFKLcVBWTEl3ArkGQ=";
> +  cargoHash = "sha256-DLOQnQJtrR7A/elOTVXEnIdLM/FuWYWAPqpbSAXHDMo=";

> Can you make the hash conditional on platform (e.g., have different ones for Darwin and Linux)?

Done.

However, it seems a bit weird since there is only [one other package][1] in Nixpkgs doing so.

[1]: https://github.com/NixOS/nixpkgs/blob/f136c5224d4f3142a8b7fe3ed6de7b0638e161c1/pkgs/by-name/at/atuin/package.nix#L22-L26
