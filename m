From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 21:03:25 +0000
Message-ID: <278526.rc1480537714@nixpkgs.nixlore.dev>
In-Reply-To: <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.patch.c3c87b0068f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480537714
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +let
> +  cfg = config.services.overseerr;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.caarlos0 ];
> +
> +  options.services.overseerr = {
> +    enable = lib.mkEnableOption;

```suggestion
    enable = lib.mkEnableOption "Overseerr, a request management and media discovery tool for the Plex ecosystem";

```
