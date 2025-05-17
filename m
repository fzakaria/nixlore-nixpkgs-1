From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.todoist-api-python: 2.1.7 -> 3.1.0
Date: Sat, 17 May 2025 20:39:48 +0000
Message-ID: <407865.rc2094205166@nixpkgs.nixlore.dev>
In-Reply-To: <407865.patch.f809761978b3@nixpkgs.nixlore.dev>
References: <407865@nixpkgs.nixlore.dev> <407865.patch.f809761978b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407865#discussion_r2094205166
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/todoist-api-python/default.nix b/pkgs/development/python-modules/todoist-api-python/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      owner = "Doist";
>      repo = "todoist-api-python";
>      tag = "v${version}";
> -    hash = "sha256-qOb9qAwjQ0MqR+mdNEkt7W8SiBhZ8gRf01TsHDkLPS4=";
> +    hash = "sha256-zDbU+lmr8k5E4q+WrPMiKi+OPfVqKhTXk06UQgLMNs4=";
>    };
>  
>    build-system = [ poetry-core ];

The build system is `hatchling`, see https://github.com/Doist/todoist-api-python/blob/main/pyproject.toml#L51C1-L53C34
