From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizincide: 2.5.5 -> 2.8.2
Date: Tue, 30 Jan 2024 12:46:57 +0000
Message-ID: <284990.rc1471151309@nixpkgs.nixlore.dev>
In-Reply-To: <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
References: <284990@nixpkgs.nixlore.dev> <284990.patch.b2c07d4a3487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284990#discussion_r1471151309
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -34,7 +39,8 @@ mkDerivation rec {
> [...]
>      '';
>      license = licenses.mpl20;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>      maintainers = [ maintainers.dtzWill ];
>    };
>  }
> +

```suggestion
```
