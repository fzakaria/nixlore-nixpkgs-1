From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Wed, 31 Jul 2024 15:36:12 +0000
Message-ID: <326383.rc1698725053@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1698725053
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,97 @@
> +# Build Support {#sec-build-support}
> +
> +## `pkgs.substitute` {#pkgs-substitute}
> +
> +`pkgs.substitute` is a wrapper around [the `substitute` function](#fun-substitute) provided by the
> +stdenv. It replaces strings in `src` as specified by the `substitutions` argument.
> +
> +In a build script, the line:

Please use `:::{.example}` blocks for all examples. This makes them more discoverable in the examples section, and easier to discern in the text body.
