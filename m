From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sat, 20 Jan 2024 00:34:06 +0000
Message-ID: <281128.rc1460083798@nixpkgs.nixlore.dev>
In-Reply-To: <281128.patch.49fc74cafd5a@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.patch.49fc74cafd5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1460083798
X-GitHub-Login: natsukium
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

```suggestion
    homepage = "https://github.com/fchollet/namex";
```
I'd like to use this URL instead since pypi's homepage has no information.
