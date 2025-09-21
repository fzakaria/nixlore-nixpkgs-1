From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add service config for hayabusa
Date: Sun, 21 Sep 2025 20:08:44 +0000
Message-ID: <381971.rc2366374243@nixpkgs.nixlore.dev>
In-Reply-To: <381971.patch.e2135c8a9cad@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev> <381971.patch.e2135c8a9cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971#discussion_r2366374243
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hayabusa.nix b/nixos/modules/services/misc/hayabusa.nix
> @@ -0,0 +1,45 @@
> [...]
> +let
> +  cfg = config.services.hayabusa;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ crinklywrappr ];
> +
> +  options.services.hayabusa = {
> +    enable = lib.mkEnableOption "Hayabusa, a configurable sysfetch that uses a daemon to cache sysinfo and run fast!";

```suggestion
    enable = lib.mkEnableOption "Hayabusa, a configurable system info fetcher that uses a daemon to cache system information for faster startup";
```
