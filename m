From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyperf: 2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 16:18:18 +0000
Message-ID: <267236.rc1391342066@nixpkgs.nixlore.dev>
In-Reply-To: <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev> <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236#discussion_r1391342066
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
> @@ -41,6 +37,6 @@ buildPythonPackage rec {
>      description = "Python module to generate and modify perf";
>      homepage = "https://pyperf.readthedocs.io/";
>      license = licenses.mit;
> -    maintainers = [ ];
> +    maintainers = [ mikecm ];
>    };
> -}
> +}

Please revert this change.
