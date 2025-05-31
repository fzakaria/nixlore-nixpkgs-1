From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Sat, 31 May 2025 00:25:40 +0000
Message-ID: <411459.rc2116899631@nixpkgs.nixlore.dev>
In-Reply-To: <411459.rc2109705694@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.rc2109705694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2116899631
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-command-r/default.nix b/pkgs/development/python-modules/llm-command-r/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "llm-command-r";
> +    tag = version;
> +    hash = "sha256-PxICRds9NJQP64HwoL7Oxd39yaIrMdAyQEbhaumJCgo=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    llm

I figured out how to avoid this and in https://github.com/NixOS/nixpkgs/pull/411459/commits/bd71ef1975619b68faac9502bc67ea351786c699 updated all to use `dependencies` not `build-system`.
