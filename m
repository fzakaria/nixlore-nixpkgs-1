From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cadwyn: init at 5.4.4
Date: Thu, 27 Mar 2025 08:16:03 +0000
Message-ID: <393351.rc2015901882@nixpkgs.nixlore.dev>
In-Reply-To: <393351.rc2015015407@nixpkgs.nixlore.dev>
References: <393351@nixpkgs.nixlore.dev> <393351.rc2015015407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393351#discussion_r2015901882
X-GitHub-Login: taranarmo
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

Though GH version contains tests, I'll fetch latest commit then with a comment to change to tags (or releases) once they arrive
