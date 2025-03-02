From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.gradio: 5.11.0 -> 5.20.0
Date: Sun, 02 Mar 2025 17:25:14 +0000
Message-ID: <382974.rc1976676551@nixpkgs.nixlore.dev>
In-Reply-To: <382974.patch.bc0e5c9d9a8d@nixpkgs.nixlore.dev>
References: <382974@nixpkgs.nixlore.dev> <382974.patch.bc0e5c9d9a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382974#discussion_r1976676551
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/groovy/default.nix b/pkgs/development/python-modules/groovy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  optional-dependencies = {
> +    dev = [
> +      pytest
> +      ruff
> +    ];
> +  };
> +

```suggestion
```
