From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Sun, 24 Nov 2024 00:39:19 +0000
Message-ID: <356705.rc1855318808@nixpkgs.nixlore.dev>
In-Reply-To: <356705.patch.a1accfb8f504@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.patch.a1accfb8f504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1855318808
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-curated-transformers/default.nix b/pkgs/development/python-modules/spacy-curated-transformers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "release-v${version}";
> +    hash = "sha256-3LL0ofVsyacMzLJtttg0Tl9SlkPex7TwWL/HVF4WkfI=";
> +  };
> +
> +  dependencies = [
> +    curated-tokenizers
> +    curated-transformers
> +    spacy

```suggestion
```
https://github.com/explosion/spacy-curated-transformers/blob/b6b6bd621077a38d2baa5e855ea2db47d0d2375b/setup.cfg#L16-L19
