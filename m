From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beanprice: init at 20240619
Date: Tue, 09 Jul 2024 21:32:03 +0000
Message-ID: <325901.rc1671264703@nixpkgs.nixlore.dev>
In-Reply-To: <325901@nixpkgs.nixlore.dev>
References: <325901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325901#discussion_r1671264703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanprice/default.nix b/pkgs/development/python-modules/beanprice/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "beanprice";
> +  version = "20240619";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "beancount";
> +    repo = pname;

```suggestion
    repo = "beanprice";
```
