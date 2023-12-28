From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simple-term-menu: init at 1.6.4
Date: Thu, 28 Dec 2023 05:08:12 +0000
Message-ID: <274960.rc1437379909@nixpkgs.nixlore.dev>
In-Reply-To: <274960.patch.50e01aa1cce2@nixpkgs.nixlore.dev>
References: <274960@nixpkgs.nixlore.dev> <274960.patch.50e01aa1cce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274960#discussion_r1437379909
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simple-term-menu/default.nix b/pkgs/development/python-modules/simple-term-menu/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  disabled = pythonOlder "3.4";
> +
> +  pname = "simple-term-menu";
> +  version = "1.6.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "be9c5dbd8df12a404b14cd8e95d6fc02d58c60e2555f65ddde41777c487fb3b9";

```suggestion
    hash = "sha256-vpxdvY3xKkBLFM2Oldb8AtWMYOJVX2Xd3kF3fEh/s7k=";
```
Could you please use SRI hash instead?
https://nixos.org/manual/nixpkgs/stable/#fetchurl
