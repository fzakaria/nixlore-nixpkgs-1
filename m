From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.8.1 -> 0.8.2
Date: Fri, 06 Dec 2024 10:19:47 +0000
Message-ID: <362079.rc1872994296@nixpkgs.nixlore.dev>
In-Reply-To: <362079.patch.a41bf37c496e@nixpkgs.nixlore.dev>
References: <362079@nixpkgs.nixlore.dev> <362079.patch.a41bf37c496e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362079#discussion_r1872994296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
> @@ -27,8 +27,8 @@ python3Packages.buildPythonPackage rec {
>    src = fetchFromGitHub {
>      owner = "astral-sh";
>      repo = "ruff";
> -    rev = "refs/tags/${version}";
> -    hash = "sha256-N3TplR+vPu2r56VP/vnOfkxN3Lh2o92kE2hFZKLXO04=";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
we should keep that to not confuse branches with tags if they are named the same
