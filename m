From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula-sans: init at 1.010
Date: Wed, 09 Apr 2025 20:31:34 +0000
Message-ID: <397471.rc2036101076@nixpkgs.nixlore.dev>
In-Reply-To: <397471.patch.c0ebaebf996e@nixpkgs.nixlore.dev>
References: <397471@nixpkgs.nixlore.dev> <397471.patch.c0ebaebf996e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397471#discussion_r2036101076
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula-sans/package.nix b/pkgs/by-name/ne/nebula-sans/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A versatile, modern, humanist sans-serif with a neutral aesthetic, designed for legibility in both digital and print applications.";
> +    maintainers = with maintainers; [ collemickens ];
> +    platforms = with platforms; all;
> +    homepage = "https://nebulasans.com/";
> +    license = licenses.ofl;

```suggestion
    license = lib.licenses.ofl;
```
