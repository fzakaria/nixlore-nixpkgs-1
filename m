From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 22:22:07 +0000
Message-ID: <417916.rc2160169375@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.5b5b18c875ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160169375
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -160,53 +160,36 @@ rec {
> [...]
> +        "10.rebuild-darwin: 1-10" = true;
> +        "10.rebuild-darwin: 11-100" = false;
> +        [...]
> +        "10.rebuild-darwin: 1" = false;
> +        "10.rebuild-darwin: 1-10" = false;
> +        "10.rebuild-linux: 11-100" = true;
> +        [...]
>        ]

The opening/closing brackets should be updated to use attrset syntax instead of list syntax.

Also, I'd recommend replacing `[...]` with `# ...`. Either should make sense, but I find it clearer to put the ellipses in a comment so that the example would be valid code.
