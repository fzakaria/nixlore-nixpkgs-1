From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 24 Nov 2024 00:30:00 +0000
Message-ID: <356705.rc1855317073@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1855317073
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = name;
> +    rev = "v${version}";
> +    hash = "sha256-otAws63xa6if9uKtMPM5HLTbp5TMLEqf76nVHqxbq6o=";
> +    fetchSubmodules = true;
> +  };
> +
> +  build-system = [
> +    cython

```suggestion
  build-system = [
    setuptools
    cython
```
