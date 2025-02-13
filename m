From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-ta: init at 0.2.86
Date: Thu, 13 Feb 2025 22:46:10 +0000
Message-ID: <381120.rc1955315731@nixpkgs.nixlore.dev>
In-Reply-To: <381120.patch.e23f28805bbf@nixpkgs.nixlore.dev>
References: <381120@nixpkgs.nixlore.dev> <381120.patch.e23f28805bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381120#discussion_r1955315731
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "twopirllc";
> +    repo = "pandas-ta";
> +    rev = "refs/tags/${version}";

you can and should just use `tag = version` now
