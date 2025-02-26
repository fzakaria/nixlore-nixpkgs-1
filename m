From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefect: init at 3.2.7
Date: Wed, 26 Feb 2025 03:10:03 +0000
Message-ID: <384484.rc1970835274@nixpkgs.nixlore.dev>
In-Reply-To: <384484.patch.aaa5a6f96bc5@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev> <384484.patch.aaa5a6f96bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484#discussion_r1970835274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "jinja2_humanize_extension";
> +    tag = "v${version}";
> +    hash = "sha256-bSSwPCPLIWIRhIgaSwHnVTj5mpvwn259GXYeGr5NHBQ=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

Here too
