From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 23 Mar 2024 17:17:25 +0000
Message-ID: <297434.rc1536664279@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1536664279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/ly.nix b/nixos/modules/services/x11/display-managers/ly.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    assertions = [
> +      {
> +        assertion = xcfg.enable;
> +        message = ''
> +          ly requires services.xserver.enable to be true

Does it really? I saw that it also support wayland.
