From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 11 Dec 2023 09:37:27 +0000
Message-ID: <272083.rc1422188965@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1422188965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,70 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +### Name the interface appropriately
> +
> +When introducing new names to the interface, such as new function, or new function attributes,
> +make sure to name it appropriately.
> +
> +Names should be self-explanatory and consistent with the rest of `lib`.
> +If there's no obvious best name, include the alternatives you considered.
> +If you don't know what name to choose, indicate this as a discussion point in the PR.

"indicate as discussion point" sounds really heavy.

This sentence also conflicts a bit with the preceding one. Do we really think contributors can't come up with any name whatsoever? It actually seems condescending.

```suggestion
```

or

```suggestion
If you don't know what name to choose, feel free to say so in the PR description.
```
