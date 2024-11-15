From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycardano: 0.11.1 -> 0.12.0
Date: Fri, 15 Nov 2024 19:27:48 +0000
Message-ID: <352776.rc1844358392@nixpkgs.nixlore.dev>
In-Reply-To: <352776.rc1843705300@nixpkgs.nixlore.dev>
References: <352776@nixpkgs.nixlore.dev> <352776.rc1843705300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352776#discussion_r1844358392
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardano-tools/default.nix b/pkgs/development/python-modules/cardano-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +
> +  propagatedBuildInputs = [
> +    requests
> +    pexpect
> +  ];
> +

This one doesn't seem to work because tests are not declared in `pyproject.toml`
