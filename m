From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geph -> geph5 : 4.99.16 -> 0.2.61
Date: Thu, 24 Apr 2025 16:01:34 +0000
Message-ID: <398813.rc2058786117@nixpkgs.nixlore.dev>
In-Reply-To: <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
References: <398813@nixpkgs.nixlore.dev> <398813.patch.c8955ea96eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398813#discussion_r2058786117
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "geph-official";
> +    repo = "geph5";
> +    rev = "geph5-client-v${finalAttrs.version}";
> +    hash = "sha256-oq/aPh60QtBQ+tdX7j1NaCCe8G5THsrqAd4Is4yc9fA=";
> +  };
> +
> +  useFetchCargoVendor = true;

is now the default
```suggestion
```
