From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-parallel-executor: init at 0.3.0
Date: Sun, 13 Apr 2025 19:09:19 +0000
Message-ID: <398423.rc2041189466@nixpkgs.nixlore.dev>
In-Reply-To: <398423.patch.6bd72ea41a2f@nixpkgs.nixlore.dev>
References: <398423@nixpkgs.nixlore.dev> <398423.patch.6bd72ea41a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398423#discussion_r2041189466
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-parallel-executor/default.nix b/pkgs/development/python-modules/colcon-parallel-executor/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +  pytestFlagsArray = [
> +    "--ignore=test/test_flake8.py"
> +    "--ignore=test/test_spell_check.py"
> +  ];
> +
> +  meta = with lib; {
> +    description = "An extension for colcon-core to process packages in parallel";

```suggestion
    description = "Extension for colcon-core to process packages in parallel";
```
