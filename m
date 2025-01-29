From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ttymer: init at 1.0.1
Date: Wed, 29 Jan 2025 20:17:36 +0000
Message-ID: <375920.rc1934525673@nixpkgs.nixlore.dev>
In-Reply-To: <375920.patch.7e4a5561a590@nixpkgs.nixlore.dev>
References: <375920@nixpkgs.nixlore.dev> <375920.patch.7e4a5561a590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375920#discussion_r1934525673
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttymer/package.nix b/pkgs/by-name/tt/ttymer/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "ttymer";
> +  version = "1.0.1";
> +  src = fetchFromGitHub {
> +    owner = "darwincereska";
> +    repo = "ttymer";
> +    tag = "v${version}";
> +    hash = "sha256-a3+TAGBz1br2TCu9FxtUN4G3H84NZwwV/fFg5/HbJ2k=";
> +

```suggestion
```
