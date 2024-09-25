From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ngs-tools, python312Packages.ngs-tools: init at 1.8.5
Date: Wed, 25 Sep 2024 00:22:56 +0000
Message-ID: <344240.rc1774248228@nixpkgs.nixlore.dev>
In-Reply-To: <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
References: <344240@nixpkgs.nixlore.dev> <344240.patch.717e1a409d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344240#discussion_r1774248228
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ngs-tools";
> +  version = "1.8.5";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "OA4jahAcWxrDwPzbzJCKIQF5tu8qk/vqn06w7C7cHeA=";

```suggestion
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
```
Please use SRI hash instead.
