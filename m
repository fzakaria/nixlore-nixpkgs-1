From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add http_config.http_headers
Date: Tue, 23 Sep 2025 18:54:39 +0000
Message-ID: <398311.rc2373192245@nixpkgs.nixlore.dev>
In-Reply-To: <398311.patch.e98b113d0aaf@nixpkgs.nixlore.dev>
References: <398311@nixpkgs.nixlore.dev> <398311.patch.e98b113d0aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398311#discussion_r2373192245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -247,6 +247,22 @@ let
>      };
>    };
>  
> +  promTypes.http_header = types.submodule {
> +    options = {
> +      values = mkOpt (types.listOf types.str) ''
> +        Header values.

```suggestion
        Additional headers to set in format CUSTOM_HEADER=123.
```
is that correct?
