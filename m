From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitingest: init at 0.1.3
Date: Mon, 24 Feb 2025 07:45:12 +0000
Message-ID: <384545.rc1967150292@nixpkgs.nixlore.dev>
In-Reply-To: <384545.rc1967130202@nixpkgs.nixlore.dev>
References: <384545@nixpkgs.nixlore.dev> <384545.rc1967130202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384545#discussion_r1967150292
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gitingest/default.nix b/pkgs/development/python-modules/gitingest/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    httpx
> +    jinja2
> +    pytestCheckHook
> +    python-multipart
> +  ];

This is not working, there's no `--version` flag on the CLI tool yet.
