From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:03:48 +0000
Message-ID: <342749.rc1914555071@nixpkgs.nixlore.dev>
In-Reply-To: <342749.rc1874811541@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.rc1874811541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1914555071
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
> @@ -2,62 +2,58 @@
> [...]
> +  disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "ethereum";
>      repo = "eth-abi";
> -    rev = "v${version}";
> -    hash = "sha256-CGAfu3Ovz2WPJOD+4W2+cOAz+wYvuIyFL333Jw66ozA=";
> +    rev = "refs/tags/v${version}";

updated in https://github.com/NixOS/nixpkgs/pull/373563
