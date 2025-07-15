From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drf-pydantic: init at 2.7.1
Date: Tue, 15 Jul 2025 03:01:37 +0000
Message-ID: <411728.rc2206181526@nixpkgs.nixlore.dev>
In-Reply-To: <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
References: <411728@nixpkgs.nixlore.dev> <411728.patch.7d692b1c1df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411728#discussion_r2206181526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-pydantic/default.nix b/pkgs/development/python-modules/drf-pydantic/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  hatchling,
> +  djangorestframework,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "drf-pydantic";
> +  version = "v2.7.1";

```suggestion
  version = "2.7.1";
```

The package version does not include any prefixes like that. That is for the tag only.
