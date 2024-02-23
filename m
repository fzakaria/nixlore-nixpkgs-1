From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc-sdk-python: init at 0.27.0
Date: Fri, 23 Feb 2024 22:35:31 +0000
Message-ID: <290714.rc1501239359@nixpkgs.nixlore.dev>
In-Reply-To: <290714.rc1501042722@nixpkgs.nixlore.dev>
References: <290714@nixpkgs.nixlore.dev> <290714.rc1501042722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290714#discussion_r1501239359
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osc-sdk/default.nix b/pkgs/development/python-modules/osc-sdk/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ruamel-yaml-pinned = ruamel-yaml.overridePythonAttrs(old: rec {
> +    version = "0.17.32";
> +    src = fetchPypi {
> +      inherit version;
> +      pname = "ruamel.yaml";
> +      hash = "sha256-7JOQY3YZFOFFQpcqXLptM8I7CFmrY0L2HPBwz8YA78I=";
> +    };
> +  });

Just wanted to respect what the source was requiring, but turns out even with current version in nixpkgs, everything seems to be working fine.
