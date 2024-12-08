From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sun, 08 Dec 2024 13:23:37 +0000
Message-ID: <342749.rc1874811541@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.9732cd60162a@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.9732cd60162a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1874811541
X-GitHub-Login: GaetanLepage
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

```suggestion
    tag = "v${version}";
```
