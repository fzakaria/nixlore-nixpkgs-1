From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Fri, 17 Jan 2025 19:08:21 +0000
Message-ID: <335221.rc1920634699@nixpkgs.nixlore.dev>
In-Reply-To: <335221.rc1720751350@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.rc1720751350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1920634699
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    jsonschema
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Currently it's not possible to run the tests
> +  # ModuleNotFoundError: No module named 'genson.schema'
> +  doCheck = false;

genson.schema is not in the setup tools so sourcing from python repo for better result.
