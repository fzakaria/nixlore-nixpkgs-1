From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-codeql: init at 0-unstable-2024-06-09
Date: Sun, 09 Jun 2024 21:11:06 +0000
Message-ID: <318603.rc1632393046@nixpkgs.nixlore.dev>
In-Reply-To: <318603.patch.2a01ccc5c44f@nixpkgs.nixlore.dev>
References: <318603@nixpkgs.nixlore.dev> <318603.patch.2a01ccc5c44f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318603#discussion_r1632393046
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-codeql/package.nix b/pkgs/by-name/gh/gh-codeql/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "0c422da4b003d8de22e6f98a31888d7c0b080837";
> +    hash = "sha256-0hpvUyFw3oC5UT6VU3rtMKR6RCKVvhJ6inY9gjOknrE=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -m755 -D $src/gh-codeql $out/bin/gh-codeql

```suggestion
    install -m755 -D gh-codeql $out/bin/gh-codeql
```
