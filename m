From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Thu, 13 Feb 2025 10:42:00 +0000
Message-ID: <381363.rc1954259629@nixpkgs.nixlore.dev>
In-Reply-To: <381363.patch.ba3b6a7fe81d@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev> <381363.patch.ba3b6a7fe81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#discussion_r1954259629
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snort2/package.nix b/pkgs/by-name/sn/snort2/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  bison,
> +  makeWrapper,
> +  libtirpc,
> +}:
> +
> +# TODO: remove this after the 25.05 release: https://github.com/NixOS/nixpkgs/pull/381363#issuecomment-2653483597
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Same here if you don't mind.
