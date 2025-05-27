From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Tue, 27 May 2025 16:58:16 +0000
Message-ID: <411459.rc2109710816@nixpkgs.nixlore.dev>
In-Reply-To: <411459.rc2109705694@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.rc2109705694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2109710816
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

It's mutually recursive otherwise. I didn't try to resolve it, though I'm sure I'd be able to do so.
