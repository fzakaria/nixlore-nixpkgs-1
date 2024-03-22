From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deej: init at 0.9.10
Date: Fri, 22 Mar 2024 23:45:40 +0000
Message-ID: <298188.rc1536391921@nixpkgs.nixlore.dev>
In-Reply-To: <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev> <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188#discussion_r1536391921
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "deej";
> +  version = "0.9.10";
> +  rev = "7567f83f2773e40cb950101d0784c96b1e566509";
> +
> +  src = fetchFromGitHub {
> +    owner = "omriharel";
> +    repo = "deej";
> +    rev = rev;

```suggestion
    rev = "v${version}";
```

you can use git tags instead.
