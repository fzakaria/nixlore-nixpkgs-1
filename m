From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fit-trackee: 0.7.31 -> 0.8.5
Date: Sun, 21 Jul 2024 16:21:16 +0000
Message-ID: <328942.rc1685772400@nixpkgs.nixlore.dev>
In-Reply-To: <328942.patch.8daf94c1f514@nixpkgs.nixlore.dev>
References: <328942@nixpkgs.nixlore.dev> <328942.patch.8daf94c1f514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328942#discussion_r1685772400
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
> @@ -25,29 +25,27 @@ let
> [...]
> -  version = "0.7.31";
> +  version = "0.8.5";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "SamR1";
>      repo = "FitTrackee";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
