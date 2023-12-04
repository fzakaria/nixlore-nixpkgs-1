From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Mon, 04 Dec 2023 19:20:29 +0000
Message-ID: <272083.rc1414372346@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1414372346
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,24 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +Follow these guidelines for proposing a change to the interface of `lib`:
> +- Motivation: Clearly describe why the change is necessary and its use cases
> +  - Check that the change benefits the user more than the added effort of looking up/keeping track of it.
> +    If the same can be done with the existing interface,
> +    consider just updating the documentation with more examples and links.
> +    This is also known as the [Fairbairn Threshold](https://wiki.haskell.org/Fairbairn_threshold).
> +- Single PR: Don't have multiple changes in one PR, instead split it up

```suggestion
- Single purpose PR: Don't have multiple changes in one PR, instead split it up. It keeps the conversation focused and has a higher chance of getting merged.
```
