From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 24 Nov 2024 00:32:57 +0000
Message-ID: <356705.rc1855318227@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.cc51d5006fa3@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.cc51d5006fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1855318227
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-transformers/default.nix b/pkgs/development/python-modules/curated-transformers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildPythonPackage rec {
> +  name = "curated-transformers";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "explosion";
> +    repo = name;

```suggestion
    repo = "curated-transformers";
```
