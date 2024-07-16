From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Tue, 16 Jul 2024 20:04:41 +0000
Message-ID: <327694.rc1680005016@nixpkgs.nixlore.dev>
In-Reply-To: <327694.patch.805cdc576a8a@nixpkgs.nixlore.dev>
References: <327694@nixpkgs.nixlore.dev> <327694.patch.805cdc576a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327694#discussion_r1680005016
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "TypicalAM";
> +    repo = "goread";
> +    rev = "v${version}";
> +    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
> +  };
> +
> +  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
> +

https://github.com/TypicalAM/goread/blob/17d8570aa804a7ac483a2e0718dc6172aa4abae1/README.md?plain=1#L117

```suggestion

  env.TEST_OFFLINE_ONLY = 1;

```
