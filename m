From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 24 Nov 2024 00:29:49 +0000
Message-ID: <356705.rc1855317062@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.648c8933d33a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1855317062
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +buildPythonPackage rec {
> +  name = "curated-tokenizers";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "explosion";
> +    repo = name;

```suggestion
    repo = "curated-tokenizers";
```
