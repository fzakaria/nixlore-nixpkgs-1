From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prefect: init at 3.2.7
Date: Sat, 01 Mar 2025 05:31:22 +0000
Message-ID: <384484.rc1976309378@nixpkgs.nixlore.dev>
In-Reply-To: <384484.rc1970835688@nixpkgs.nixlore.dev>
References: <384484@nixpkgs.nixlore.dev> <384484.rc1970835688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384484#discussion_r1976309378
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2-humanize-extension/default.nix b/pkgs/development/python-modules/jinja2-humanize-extension/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    humanize
> +    jinja2
> +  ];
> +
> +  pythonImportsCheck = [

I think this comment hasn't been addressed either
