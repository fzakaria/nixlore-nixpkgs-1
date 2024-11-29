From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xautocfg: init at 1.2
Date: Fri, 29 Nov 2024 09:31:28 +0000
Message-ID: <335733.rc1863225258@nixpkgs.nixlore.dev>
In-Reply-To: <335733.patch.5aeb48131e9a@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev> <335733.patch.5aeb48131e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733#discussion_r1863225258
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [
> +    libX11
> +    libXi
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "MANPREFIX=$(out)"

```suggestion
    "PREFIX=${placeholder "out"}"
    "MANPREFIX=${placeholder "out"}"
```
