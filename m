From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cpe: init at 1.2.1
Date: Fri, 05 Jul 2024 09:21:10 +0000
Message-ID: <324744.rc1666567426@nixpkgs.nixlore.dev>
In-Reply-To: <324744.patch.6f80b637fb6c@nixpkgs.nixlore.dev>
References: <324744@nixpkgs.nixlore.dev> <324744.patch.6f80b637fb6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324744#discussion_r1666567426
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "cpe";
> +  version = "1.2.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "nilp0inter";
> +    repo = "cpe";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
