From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.21 -> 0.3.28
Date: Tue, 24 Sep 2024 06:15:16 +0000
Message-ID: <343205.rc1772691217@nixpkgs.nixlore.dev>
In-Reply-To: <343205.rc1772394986@nixpkgs.nixlore.dev>
References: <343205@nixpkgs.nixlore.dev> <343205.rc1772394986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343205#discussion_r1772691217
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colbert-ai/default.nix b/pkgs/development/python-modules/colbert-ai/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ninja
> +    scipy
> +    tqdm
> +    transformers
> +    ujson
> +    torch
> +    faiss
> +  ];

Good, however, `torch` needs to be in `dependencies` or else it won't build.
