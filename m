From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 12:12:15 +0000
Message-ID: <354032.rc2071524609@nixpkgs.nixlore.dev>
In-Reply-To: <354032.rc2068054897@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.rc2068054897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2071524609
X-GitHub-Login: PatrickDaG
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

Yeah. Seems I forgot to change it after copying from the signal options. Is the new description better?
