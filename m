From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:58:04 +0000
Message-ID: <364975.rc1885071072@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885071072
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixie-clock/package.nix b/pkgs/by-name/ni/nixie-clock/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "NewDawn0";
> +    repo = "nixieClock";
> +    rev = "e6bde15c65b28da6318877bf0899aad915655b15";
> +    sha256 = "sha256-Lj98eghrucupnzdkMjGCPtGWO8NQ5ipQymsYUAl+XRU=";
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  name = "nixie-clock";

```suggestion
  pname = "nixie-clock";
```
