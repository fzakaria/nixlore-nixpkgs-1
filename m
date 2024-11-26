From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.spacy-models: fix model builds
Date: Tue, 26 Nov 2024 07:21:30 +0000
Message-ID: <356705.rc1857940944@nixpkgs.nixlore.dev>
In-Reply-To: <356705.rc1855318509@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev> <356705.rc1855318509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705#discussion_r1857940944
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curated-transformers/default.nix b/pkgs/development/python-modules/curated-transformers/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    curated-tokenizers
> +    huggingface-hub
> +    tokenizers
> +    torch
> +  ];

Upstream `setup.cfg` is wrong. I am one of the two developers of (spacy)?-curated-(tokenizers|transformers). I'll try to get it fixed for the next release.
