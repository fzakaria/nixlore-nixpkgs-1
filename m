From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bip32: init at 3.4
Date: Sun, 29 Oct 2023 18:05:23 +0000
Message-ID: <263636.rc1375486080@nixpkgs.nixlore.dev>
In-Reply-To: <263636.rc1375473395@nixpkgs.nixlore.dev>
References: <263636@nixpkgs.nixlore.dev> <263636.rc1375473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263636#discussion_r1375486080
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-bip32/default.nix b/pkgs/development/python-modules/python-bip32/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "python-bip32";
> +  version = "3.4";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    inherit version;

Sorry yeah, that was left over from attempting to use `fetchPypi` ><
