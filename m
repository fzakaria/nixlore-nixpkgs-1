From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 13:15:20 +0000
Message-ID: <354032.rc2068642656@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068054897@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068054897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2068642656
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
> @@ -0,0 +1,110 @@
> [...]
> +    ;
> +  inherit (lib.types) str;
> +  cfg = config.services.netbird.server.proxy;
> +in
> +{
> +  options.services.netbird.server.proxy = {
> +
> +    enableNginx = mkEnableOption "Nginx reverse-proxy for the netbird signal service";

Alright, thanks. Still, the current description focusses on the signal module, though the proxy module adds proxy functionality for all netbird components.
