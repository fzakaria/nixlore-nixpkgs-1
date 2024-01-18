From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:13:32 +0000
Message-ID: <275448.rc1457500122@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457500122
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ollama-webui.nix b/nixos/modules/services/web-apps/ollama-webui.nix
> @@ -0,0 +1,94 @@
> [...]
> +        as a Nix package or a NixOS module.
> +        The URL to the Ollama backend service can be set in this module, but overriden
> +        later in the running Ollama-WebUI as well.
> +
> +        Optional: This module is configured to run locally, but can be served from a (home) server,
> +        ideally behind a secured reverse-proxy.
> +        Look at <https://nixos.wiki/wiki/Nginx> or <https://nixos.wiki/wiki/Caddy>
> +        on how to set up a reverse proxy.

do you think referencing the caddy file of the original repo would be a good idea ?
https://github.com/ollama-webui/ollama-webui/blob/main/Caddyfile.localhost
