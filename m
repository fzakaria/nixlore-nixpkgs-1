From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: init at 0.4.1
Date: Fri, 08 Aug 2025 22:43:21 +0000
Message-ID: <418162.rc2264092748@nixpkgs.nixlore.dev>
In-Reply-To: <418162.patch.dd35f74ce8ad@nixpkgs.nixlore.dev>
References: <418162@nixpkgs.nixlore.dev> <418162.patch.dd35f74ce8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418162#discussion_r2264092748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KawaYww";
> +    repo = "tola";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SItwtT5zQaK17m1Vp9xkxAFKYT22glIUbBv8CB92Rps=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
