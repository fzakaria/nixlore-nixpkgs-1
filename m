From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Wed, 05 Feb 2025 12:30:53 +0000
Message-ID: <378400.rc1942801504@nixpkgs.nixlore.dev>
In-Reply-To: <378400.rc1938919206@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev> <378400.rc1938919206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#discussion_r1942801504
X-GitHub-Login: SuperSandro2000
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

The uv somehow fails to find its libraries. Is it unpatched? some precompiled binary? Worst case just skip the test.
