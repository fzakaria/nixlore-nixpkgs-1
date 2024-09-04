From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Wed, 04 Sep 2024 11:35:22 +0000
Message-ID: <337542.rc1743603339@nixpkgs.nixlore.dev>
In-Reply-To: <337542.patch.b7634b5f7765@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.patch.b7634b5f7765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1743603339
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/web3/default.nix b/pkgs/development/python-modules/web3/default.nix
> @@ -29,32 +30,29 @@ buildPythonPackage rec {
> [...]
>      repo = "web3.py";
>      rev = "v${version}";
> -    hash = "sha256-RNWCZQjcse415SSNkHhMWckDcBJGFZnjisckF7gbYY8=";
> +    hash = "sha256-lxCd1Cc79SW8uQrKom9Lqeb7VPuj2nKFlCj51EgSSuk=";
>    };
>  
>    # Note: to reflect the extra_requires in main/setup.py.
>    passthru.optional-dependencies = {

```suggestion
  optional-dependencies = {
```
