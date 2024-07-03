From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicstat: init at 0-unstable-2018-05-09
Date: Wed, 03 Jul 2024 21:37:29 +0000
Message-ID: <324417.rc1664842564@nixpkgs.nixlore.dev>
In-Reply-To: <324417.patch.8c11d8fcc289@nixpkgs.nixlore.dev>
References: <324417@nixpkgs.nixlore.dev> <324417.patch.8c11d8fcc289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324417#discussion_r1664842564
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicstat/package.nix b/pkgs/by-name/ni/nicstat/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d "$out/bin"
> +    install -m 755 nicstat "$out/bin"
> +
> +    install -d "$out/share/man/man1"
> +    install -m 644 nicstat.1 "$out/share/man/man1"

```suggestion
    installManPage nicstat.1
```
