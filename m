From: "ppentchev" <ppentchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.typedload: init at 2.37
Date: Sun, 08 Jun 2025 20:20:43 +0000
Message-ID: <405037.rc2134817702@nixpkgs.nixlore.dev>
In-Reply-To: <405037.rc2134426758@nixpkgs.nixlore.dev>
References: <405037@nixpkgs.nixlore.dev> <405037.rc2134426758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405037#discussion_r2134817702
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typedload/default.nix b/pkgs/development/python-modules/typedload/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    meta = with lib; {
> +      homepage = "https://ltworf.github.io/typedload/";
> +      description = "Load and dump json-like data into typed data structures";
> +      license = licenses.gpl3;
> +      maintainers = with maintainers; [ ppentchev ];
> +    };
> +
> +    propagatedBuildInputs = [ setuptools ];

Fixed in 0f9707085d655e1fc51539fb1f0264e5ac48767d; thanks!
