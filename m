From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sat, 20 Jan 2024 13:54:45 +0000
Message-ID: <281128.rc1460452930@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1460083798@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1460083798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1460452930
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/namex/default.nix b/pkgs/development/python-modules/namex/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [ "namex" ];
> +
> +  # This packages has no tests.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A simple utility to separate the implementation of your Python package and its public API surface";
> +    homepage = "https://pypi.org/project/namex/";

Done !
