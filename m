From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.beanquery: init at 0.1.0
Date: Tue, 09 Jul 2024 21:33:14 +0000
Message-ID: <325917.rc1671265936@nixpkgs.nixlore.dev>
In-Reply-To: <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
References: <325917@nixpkgs.nixlore.dev> <325917.patch.ea3e2b7b8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325917#discussion_r1671265936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "beanquery";
> +  version = "20240630";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "beancount";
> +    repo = pname;

```suggestion
  version = "0-unstbale-2024-06-30";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "beancount";
    repo = "beanquery";
```
