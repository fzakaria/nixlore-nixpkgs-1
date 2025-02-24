From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitingest: init at 0.1.3
Date: Mon, 24 Feb 2025 07:23:01 +0000
Message-ID: <384545.rc1967130803@nixpkgs.nixlore.dev>
In-Reply-To: <384545.patch.79e123fe7520@nixpkgs.nixlore.dev>
References: <384545@nixpkgs.nixlore.dev> <384545.patch.79e123fe7520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384545#discussion_r1967130803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gitingest/default.nix b/pkgs/development/python-modules/gitingest/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "test_cli_with_default_options"
> +    "test_cli_with_options"
> +    "test_run_ingest_query"
> +  ];
> +
> +  meta = {
> +    description = "Replace 'hub' with 'ingest' in any github url to get a prompt-friendly extract of a codebase";
> +    homepage = "https://github.com/cyclotruc/gitingest";

```suggestion
    homepage = "https://github.com/cyclotruc/gitingest";
    changelog = "https://github.com/cyclotruc/gitingest/releases/tag/v${version}";
```
