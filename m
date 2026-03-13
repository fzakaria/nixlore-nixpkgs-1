From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-migrate: init at 0.1.1
Date: Fri, 13 Mar 2026 16:29:42 +0000
Message-ID: <387698.rc2932380403@nixpkgs.nixlore.dev>
In-Reply-To: <387698.rc2928855421@nixpkgs.nixlore.dev>
References: <387698@nixpkgs.nixlore.dev> <387698.rc2928855421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387698#discussion_r2932380403
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-migrate.nix
> @@ -0,0 +1,53 @@
> [...]
> +  dependencies = [
> +    safety
> +  ];
> +
> +  pythonImportsCheck = [ "poetry_plugin_migrate" ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

It works fine without the coverage plugin, nice
