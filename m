From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Fri, 07 Feb 2025 17:06:57 +0000
Message-ID: <378400.rc1946876011@nixpkgs.nixlore.dev>
In-Reply-To: <378400.rc1938919206@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev> <378400.rc1938919206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#discussion_r1946876011
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pydantic
> +    sse-starlette
> +    starlette
> +    uvicorn
> +  ];
> +
> +  pythonImportsCheck = [ "mcp" ];
> +

It's a [Python wrapper](https://github.com/NixOS/nixpkgs/blob/b517231a300860a6bd8fa4aacb3ebf9d30d4e383/pkgs/development/python-modules/uv/default.nix#L10) around a [Rust package](https://github.com/NixOS/nixpkgs/blob/b517231a300860a6bd8fa4aacb3ebf9d30d4e383/pkgs/by-name/uv/uv/package.nix#L19).

Anyway, inspecting these packages didn't ring any bells so I guess I'll remove the tests.
