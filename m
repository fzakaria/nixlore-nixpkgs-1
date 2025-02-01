From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Sat, 01 Feb 2025 20:41:32 +0000
Message-ID: <378400.rc1938342286@nixpkgs.nixlore.dev>
In-Reply-To: <378400@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#discussion_r1938342286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sse-starlette
> +    starlette
> +    uvicorn
> +  ];
> +
> +  pythonImportsCheck = [ "mcp" ];
> +
> +  # no tests implemented

What is this https://github.com/modelcontextprotocol/python-sdk/tree/main/tests then?
