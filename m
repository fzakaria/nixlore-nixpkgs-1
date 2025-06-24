From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bink-player: init at 2025.05
Date: Tue, 24 Jun 2025 20:22:14 +0000
Message-ID: <417387.rc2164835127@nixpkgs.nixlore.dev>
In-Reply-To: <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
References: <417387@nixpkgs.nixlore.dev> <417387.patch.a476a98b1221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417387#discussion_r2164835127
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bink-player/package.nix b/pkgs/by-name/bi/bink-player/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchurl,
> +  autoPatchelfHook,
> +  p7zip,
> +  libGL,
> +  libX11,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
