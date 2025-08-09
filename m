From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cproxy: init at 4.2.2
Date: Sat, 09 Aug 2025 21:28:26 +0000
Message-ID: <384784.rc2264982933@nixpkgs.nixlore.dev>
In-Reply-To: <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
References: <384784@nixpkgs.nixlore.dev> <384784.patch.5dff09858ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384784#discussion_r2264982933
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cproxy/package.nix b/pkgs/by-name/cp/cproxy/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "NOBLES5E";
> +    repo = "cproxy";
> +    tag = "v${version}";
> +    hash = "sha256-WU2goAiTPE8cTK3dDSX+RHvVBoY5QMBTZc1bu8ZOQn8=";
> +  };
> +
> +  cargoHash = "sha256-MTBaraHZ60QhgaQn95pmFb23nC6D+KLWAmS186qyaFg=";
> +  useFetchCargoVendor = true;

```suggestion
```
no need
