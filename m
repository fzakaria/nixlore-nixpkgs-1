From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 11:26:53 +0000
Message-ID: <400649.rc2058162446@nixpkgs.nixlore.dev>
In-Reply-To: <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev> <400649.patch.7b9c6346ffc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#discussion_r2058162446
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
> @@ -225,7 +254,15 @@ runCommand "make-wrapper-test"
> [...]
> +    ]
> +    # --add-flag and --append-flag work
> +    + mkArgTest "test-arg" [
> +      "abc 'aaaaa' jkhhjk"
> +      "xyz ggg"
> +    ]
>      # given flags are kept
>      + mkTest "test-args foo" "abc foo xyz"

Use `mkArgTest` here for consistency.
