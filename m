From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Mon, 08 Apr 2024 11:11:40 +0000
Message-ID: <301730.rc1555644301@nixpkgs.nixlore.dev>
In-Reply-To: <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.patch.ef0d7b755bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1555644301
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    rev = "c9a7752b08e6bba937ef4f5435902afd41b6957f";
> +    hash = "sha256-VD2aAzlCnJ6mxPUSbNRfMOlslM8kLPqrAI2ah6sX9cU=";
> +  };
> +
> +  npmDepsHash = "sha256-/SvVDX3CSPKs6FVANVzXcrxhXrpBA2WE2bGdg5yYjK0=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} ./package-lock.json

ditto

I think [this lockfile](https://github.com/luizcorreia/spectral-language-server/blob/c9a7752b08e6bba937ef4f5435902afd41b6957f/package-lock.json) should be useful for the packaging.
