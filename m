From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/fastcov: Init at v1.16
Date: Mon, 07 Jul 2025 04:47:18 +0000
Message-ID: <423044.rc2188961074@nixpkgs.nixlore.dev>
In-Reply-To: <423044.patch.05623acb5d47@nixpkgs.nixlore.dev>
References: <423044@nixpkgs.nixlore.dev> <423044.patch.05623acb5d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423044#discussion_r2188961074
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcov/default.nix b/pkgs/development/python-modules/fastcov/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "fastcov";
> +  version = "1.16";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "RPGillespie6";
> +    repo = "fastcov";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
