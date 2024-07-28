From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update juniper
Date: Sun, 28 Jul 2024 02:25:53 +0000
Message-ID: <330420.rc1694046750@nixpkgs.nixlore.dev>
In-Reply-To: <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
References: <330420@nixpkgs.nixlore.dev> <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330420#discussion_r1694046750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -1,42 +1,39 @@
> [...]
> +      transpiles to Arduino C++, which is then compiled to an Arduino
> +      executable.
>      '';
>      homepage = "https://www.juniper-lang.org/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ AlexSKaye ];

```suggestion
    maintainers = with lib.maintainers; [ AlexSKaye ];
```
