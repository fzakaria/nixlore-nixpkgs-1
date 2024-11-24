From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 24 Nov 2024 00:31:03 +0000
Message-ID: <356705.rc1855317228@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1855317228
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    cython
> +  ];
> +
> +  dependencies = [
> +    regex
> +  ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
