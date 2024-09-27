From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:15:24 +0000
Message-ID: <342749.rc1777985262@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.524b1a009acf@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.524b1a009acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777985262
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "mlodewijck";
> +    repo = pname;
> +    rev = "4b45c576567fb0293acb93a308c97cbaba3caa5f";

Please open an upstream issue asking for tags.
