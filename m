From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plyara: init at 2.1.1
Date: Sat, 07 Dec 2024 21:59:30 +0000
Message-ID: <362909.rc1874570497@nixpkgs.nixlore.dev>
In-Reply-To: <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
References: <362909@nixpkgs.nixlore.dev> <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362909#discussion_r1874570497
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-n1/LT8a5RKkuwpedzFTZzzoCsWbJm/755y1TTHq5Hm0=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
This isn't listed in the project's pyproject.toml
