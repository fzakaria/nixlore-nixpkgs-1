From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Fri, 29 Mar 2024 15:31:01 +0000
Message-ID: <295651.rc1544625568@nixpkgs.nixlore.dev>
In-Reply-To: <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev> <295651.patch.6a3ecb0f6a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#discussion_r1544625568
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "spoorn";
> +    repo = "poeblix";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
> +  };
> +
> +  postPatch = ''
> +    sed -i '/poetry =/d' pyproject.toml

```suggestion
```
Add poetry to buildInputs.
