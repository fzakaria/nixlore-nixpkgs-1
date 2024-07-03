From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastapi-cli: init at 0.0.4
Date: Wed, 03 Jul 2024 11:04:57 +0000
Message-ID: <324284.rc1664011233@nixpkgs.nixlore.dev>
In-Reply-To: <324284.patch.e03a1b329aec@nixpkgs.nixlore.dev>
References: <324284@nixpkgs.nixlore.dev> <324284.patch.e03a1b329aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324284#discussion_r1664011233
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-cli/package.nix b/pkgs/by-name/fa/fastapi-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "fastapi-cli";
> +  version = "0.0.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tiangolo";
> +    repo = "fastapi-cli";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
