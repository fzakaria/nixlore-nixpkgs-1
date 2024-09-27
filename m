From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 00:19:33 +0000
Message-ID: <342749.rc1777870630@nixpkgs.nixlore.dev>
In-Reply-To: <342749.rc1768107396@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.rc1768107396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777870630
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-hash/default.nix b/pkgs/development/python-modules/eth-hash/default.nix
> @@ -1,41 +1,50 @@
> [...]
> -  version = "0.5.2";
> -  format = "setuptools";
> -  disabled = pythonOlder "3.5";
> +  version = "0.7.0";
> +
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

Just to keep it consistent with the other files.
