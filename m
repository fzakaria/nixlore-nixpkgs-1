From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Fri, 05 Apr 2024 14:50:46 +0000
Message-ID: <299429.rc1553795253@nixpkgs.nixlore.dev>
In-Reply-To: <299429.patch.f823ca3236d0@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.patch.f823ca3236d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1553795253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfdiskcache/default.nix b/pkgs/development/python-modules/dfdiskcache/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  preCheck = ''
> +    # Needed for Permission denied: '/homeless-shelter'
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +

Also missing pythonImportsCheck and running tests https://github.com/thombashi/df-diskcache/tree/master/tests
