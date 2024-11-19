From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gower: init at 0.1.2
Date: Tue, 19 Nov 2024 08:33:53 +0000
Message-ID: <350747.rc1847893852@nixpkgs.nixlore.dev>
In-Reply-To: <350747.patch.0af8b18cef1a@nixpkgs.nixlore.dev>
References: <350747@nixpkgs.nixlore.dev> <350747.patch.0af8b18cef1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350747#discussion_r1847893852
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gower/default.nix b/pkgs/development/python-modules/gower/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildPythonPackage rec {
> +
> +  pname = "gower";
> +  version = "0.1.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    inherit pname version;

```suggestion
```
bad rebase
