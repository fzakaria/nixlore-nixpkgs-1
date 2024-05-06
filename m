From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scikit-bio: unbreak, refactor, run tests, adopt
Date: Mon, 06 May 2024 15:33:02 +0000
Message-ID: <309586.rc1591183742@nixpkgs.nixlore.dev>
In-Reply-To: <309586.patch.a23b904c8b72@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev> <309586.patch.a23b904c8b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586#discussion_r1591183742
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
> @@ -1,53 +1,75 @@
> [...]
>  buildPythonPackage rec {
> -  version = "0.6.0";
> -  format = "setuptools";
>    pname = "scikit-bio";
> +  version = "0.6.0";
> +  pyproject = true;
> +
>    disabled = !isPy3k;

```suggestion
```
We don't care about Python2 anymore.
