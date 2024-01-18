From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:06:29 +0000
Message-ID: <275448.rc1457491145@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457491145
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ollama-webui.nix b/nixos/modules/services/web-apps/ollama-webui.nix
> @@ -0,0 +1,94 @@
> [...]
> +        ideally behind a secured reverse-proxy.
> +        Look at <https://nixos.wiki/wiki/Nginx> or <https://nixos.wiki/wiki/Caddy>
> +        on how to set up a reverse proxy.
> +      '');
> +
> +      ollama-webui-package = mkPackageOption pkgs "ollama-webui" { };
> +
> +      host = mkOption {

this host isn't used anywhere, is that intentional ?
