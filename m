From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-weather: init at 0-unstable-2025-08-23
Date: Sat, 16 Aug 2025 00:39:50 +0000
Message-ID: <422056.rc2280070358@nixpkgs.nixlore.dev>
In-Reply-To: <422056.patch.2dd69fd52ed4@nixpkgs.nixlore.dev>
References: <422056@nixpkgs.nixlore.dev> <422056.patch.2dd69fd52ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422056#discussion_r2280070358
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix b/pkgs/by-name/co/cosmic-ext-applet-weather/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cosmic-utils";
> +    repo = "cosmic-ext-applet-weather";
> +    rev = "bcab9f3bf027f44b12ec6fb67e6ccc2dc0ae593f";
> +    hash = "sha256-MrkVVrxJ2ceHKdOWCLz6ps3Jpx2Ggkqc0cajgIFr+vI=";
> +  };
> +
> +  useFetchCargoVendor = true;

```suggestion
```
no need
