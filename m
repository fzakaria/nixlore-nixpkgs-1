From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:17:03 +0000
Message-ID: <342749.rc1777986124@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.76e9ed6522c5@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.76e9ed6522c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777986124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  pythonImportsCheck = [ "trie" ];
> +
> +  meta = with lib; {
> +    description = "Python library which implements the Ethereum Trie structure";
> +    homepage = "https://github.com/ethereum/py-trie";
> +    license = licenses.mit;
> +    maintainers = [ ];

Shouldn't be empty
