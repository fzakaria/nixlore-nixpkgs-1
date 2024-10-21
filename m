From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] florist: init at 24.2
Date: Mon, 21 Oct 2024 16:18:06 +0000
Message-ID: <350193.rc1809118375@nixpkgs.nixlore.dev>
In-Reply-To: <350193.patch.bdef0396f569@nixpkgs.nixlore.dev>
References: <350193@nixpkgs.nixlore.dev> <350193.patch.bdef0396f569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350193#discussion_r1809118375
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "florist";
> +    rev = "refs/heads/${version}";
> +    hash = "sha256-EFGmcQfWpxEWfsAoQrHegTlizl6siE8obKx+fCpVwUQ=";
> +  };
> +
> +  configurePhase = ''
> +    ./configure --enable-shared --prefix=$out
> +  '';

```suggestion
  configureFlags = [ "--enable-shared" ];
```
