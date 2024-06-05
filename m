From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlpage : 0.20.0 -> 0.22.0
Date: Wed, 05 Jun 2024 11:43:13 +0000
Message-ID: <317280.rc1627594034@nixpkgs.nixlore.dev>
In-Reply-To: <317280.patch.85b88a02f691@nixpkgs.nixlore.dev>
References: <317280@nixpkgs.nixlore.dev> <317280.patch.85b88a02f691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317280#discussion_r1627594034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sqlpage/default.nix b/pkgs/servers/sqlpage/default.nix
> @@ -31,25 +31,29 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "lovasoa";
>      repo = "SQLpage";
>      rev = "v${version}";
> -    sha256 = "sha256-zmAnlsYL36qqO2cLSVdsnUG47xHslOvDzcGICNxG/5c=";
> -  };
> +    sha256 = "sha256-FSMf1B/2ZyOikkwmt3YLtKYs7NCf3N91SKQK73kWieQ=";

```suggestion
    hash = "sha256-FSMf1B/2ZyOikkwmt3YLtKYs7NCf3N91SKQK73kWieQ=";
```
