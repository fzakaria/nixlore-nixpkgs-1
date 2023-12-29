From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve documentation for writeText* functions
Date: Fri, 29 Dec 2023 20:42:59 +0000
Message-ID: <277171.rc1438405857@nixpkgs.nixlore.dev>
In-Reply-To: <277171.rc1438292973@nixpkgs.nixlore.dev>
References: <277171@nixpkgs.nixlore.dev> <277171.rc1438292973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277171#discussion_r1438405857
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -60,9 +60,57 @@ This sets [`allowSubstitutes` to `false`](https://nixos.org/nix/manual/#adv-attr
> [...]
> +    echo "This is my cool script!"
> +  '';
> +
> +  # (Optional) Whether the resulting file should have the execute permission.
> +  # Defaults to false.
> +  executable = true;
> +
> +  # (Optional) Path of the resulting file relative to the derivation output.

I think it's ok to conflate outputs and output paths for the sake of brevity.
The "output's" could be mistaken for a mistyped "outputs", from which those (few?) readers then have to backtrack. Unfortunately I encounter bad grammar sometimes, so I'm one of those.
