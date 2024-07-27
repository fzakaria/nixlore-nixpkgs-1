From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update juniper
Date: Sat, 27 Jul 2024 18:40:43 +0000
Message-ID: <330420.rc1694002369@nixpkgs.nixlore.dev>
In-Reply-To: <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
References: <330420@nixpkgs.nixlore.dev> <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330420#discussion_r1694002369
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -1,42 +1,34 @@
> [...]
>      '';
>      homepage = "https://www.juniper-lang.org/";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +    maintainers = with maintainers; [ AlexSKaye ];
> +    mainProgram = "Juniper";
> +    platforms = dotnet-sdk.meta.platforms;

```suggestion
    inherit (dotnet-sdk.meta) platforms;
```
