From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzf-rs: init at 1.0.0
Date: Fri, 25 Apr 2025 21:24:14 +0000
Message-ID: <401638.rc2060898739@nixpkgs.nixlore.dev>
In-Reply-To: <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
References: <401638@nixpkgs.nixlore.dev> <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401638#discussion_r2060898739
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ringsaturn";
> +    repo = "tzf-rs";
> +    rev = "v${version}";
> +    hash = "sha256-cYi8FsB1aR0h1HxqkdFlLwCLzRwVM9Ak1LtjHezCSe0=";
> +  };
> +
> +  useFetchCargoVendor = true;

is the default now
```suggestion
```
