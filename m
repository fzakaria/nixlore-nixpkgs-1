From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Fri, 06 Jun 2025 23:57:13 +0000
Message-ID: <391544.rc2133084143@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133084143
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -652,11 +652,11 @@ let
> [...]
> -      # context on the explicit arguments of "args" too. This update
> -      # operator is used to make the "args@{ ... }: with args.lib;" notation
> -      # works.
>      in
> +    # Note: we append in the opposite order such that we can add an error
> +    # context on the explicit arguments of "args" too. This update
> +    # operator is used to make the "args@{ ... }: with args.lib;" notation
> +    # works.

Was this comment moved intentionally? Seems like an unrelated change.
