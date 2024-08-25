From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Sun, 25 Aug 2024 02:06:56 +0000
Message-ID: <331375.rc1730195403@nixpkgs.nixlore.dev>
In-Reply-To: <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev> <331375.patch.b32beea79aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#discussion_r1730195403
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -872,6 +878,62 @@ rec {
> [...]
> +      { outPath = "b/"; }
> +      { outPath = "c/"; }
> +    ]
> +    ```
> +    :::
> +  */
> +  recursiveCollect =
> +  pred:

@roberth Probably `pred` should also take the `path` just like https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2308525661
