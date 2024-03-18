From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:24:14 +0000
Message-ID: <295646.rc1528166185@nixpkgs.nixlore.dev>
In-Reply-To: <295646.r1942360768@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.r1942360768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528166185
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml_0/default.nix b/pkgs/development/python-modules/pydantic-yaml_0/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "NowanIlfideme";
> +    repo = "pydantic-yaml";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";

```suggestion
    hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
```
