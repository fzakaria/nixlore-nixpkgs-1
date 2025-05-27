From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 16:55:32 +0000
Message-ID: <411459.rc2109705694@nixpkgs.nixlore.dev>
In-Reply-To: <411459.patch.42fa505cf79a@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.patch.42fa505cf79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2109705694
X-GitHub-Login: josh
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

I've seen this, having to put `llm` in `build-system` instead. Does the new `withPlugins` packaging approach now require or could help fix this quirk?
