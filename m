From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] age-plugin-xwing: init at 0.2.0
Date: Tue, 18 Feb 2025 17:12:57 +0000
Message-ID: <380587.rc1960168947@nixpkgs.nixlore.dev>
In-Reply-To: <380587.r2624325731@nixpkgs.nixlore.dev>
References: <380587@nixpkgs.nixlore.dev> <380587.r2624325731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380587#discussion_r1960168947
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-xwing/package.nix b/pkgs/by-name/ag/age-plugin-xwing/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "age-plugin-xwing";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Rixxc";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

We can use `tag` now.
