From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Ollama-webui package and service for Mixtral
Date: Thu, 18 Jan 2024 14:09:07 +0000
Message-ID: <275448.rc1457494433@nixpkgs.nixlore.dev>
In-Reply-To: <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev> <275448.patch.1fa595ae855b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448#discussion_r1457494433
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama-webui/default.nix b/pkgs/tools/misc/ollama-webui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rev = "77c1a77fccb04337ff95440030cd051fd16c2cd8";
> +    hash = "sha256-u7h2tpHgtQwYXornslY3CZjKjigqBK2mHmaiK1EoEgk=";
> +  };
> +  # dependencies are downloaded into a separate node_modules Nix package
> +  npmDepsHash = "sha256-SI2dPn1SwbGwl8093VBtcDsA2eHSxr3UUC+ta68w2t8=";
> +
> +  # We have to bake in the default URL it will use for ollama webserver here,
> +  # but it can be overriden in the UI later.

when you say it can be overridden later, does that mean inside the module ?
just wondering if you still need to add the override.
