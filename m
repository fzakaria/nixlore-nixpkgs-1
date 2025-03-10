From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Mon, 10 Mar 2025 12:17:34 +0000
Message-ID: <363017.rc1987171472@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.5727d2d25972@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.5727d2d25972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r1987171472
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apksigtool/default.nix b/pkgs/development/python-modules/apksigtool/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "obfusk";
> +    repo = "apksigtool";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-22dQLH9iMy+UqC90fGZ0STpU55+922SzQTR+dztl6R8=";
> +  };
> +

```suggestion
  build-system = [ setuptools ];
```
