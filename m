From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyroaring: init at 1.0.0
Date: Mon, 31 Mar 2025 02:51:47 +0000
Message-ID: <394749.rc2020357257@nixpkgs.nixlore.dev>
In-Reply-To: <394749.patch.7fd2327ca576@nixpkgs.nixlore.dev>
References: <394749@nixpkgs.nixlore.dev> <394749.patch.7fd2327ca576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394749#discussion_r2020357257
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "pyroaring";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Ezibenroc";
> +    repo = "PyRoaringBitMap";
> +    rev = version;

```suggestion
    tag = version;
```
