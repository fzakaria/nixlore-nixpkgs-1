From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.examples: init at 1.0.2
Date: Sat, 12 Oct 2024 07:32:40 +0000
Message-ID: <299322.rc1797625497@nixpkgs.nixlore.dev>
In-Reply-To: <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
References: <299322@nixpkgs.nixlore.dev> <299322.patch.8e2193c6964a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299322#discussion_r1797625497
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/examples/default.nix b/pkgs/development/python-modules/examples/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  patches = [
> +    ./update-poetry.patch
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/timothycrosley/examples";
> +    description = "Tests and Documentation Done by Example.";

```suggestion
    description = "Tests and Documentation Done by Example";
```
