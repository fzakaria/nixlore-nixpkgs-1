From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connectome-workbench: init at 2.0.0
Date: Mon, 22 Jul 2024 21:17:37 +0000
Message-ID: <321889.rc1687152383@nixpkgs.nixlore.dev>
In-Reply-To: <321889.patch.4ac099046ac3@nixpkgs.nixlore.dev>
References: <321889@nixpkgs.nixlore.dev> <321889.patch.4ac099046ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321889#discussion_r1687152383
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/connectome-workbench/package.nix b/pkgs/by-name/co/connectome-workbench/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Washington-University";
> +    repo = "workbench";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-d0J5bXp6mJlUQBmInxPXPkd5P5H+3F6fE9fc8pD1fUc=";
> +  };
> +
> +  sourceRoot = "source/src";

```suggestion
  sourceRoot = "${src.name}/src";
```
