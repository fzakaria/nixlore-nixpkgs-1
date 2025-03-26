From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Wed, 26 Mar 2025 21:21:11 +0000
Message-ID: <393351.rc2015015407@nixpkgs.nixlore.dev>
In-Reply-To: <393351.patch.8837283fb6f5@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.patch.8837283fb6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2015015407
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/issubclass/default.nix b/pkgs/development/python-modules/issubclass/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-dA2rypWtvSVELR3WFu1FUEarlVHDhRR1jcKR9DH97TU=";
> +  };

fetchFromGitHub is preferred unless there is a good reason, if so, put a comment.
