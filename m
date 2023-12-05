From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add contribution guidelines
Date: Tue, 05 Dec 2023 15:28:48 +0000
Message-ID: <272083.rc1415813232@nixpkgs.nixlore.dev>
In-Reply-To: <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
References: <272083@nixpkgs.nixlore.dev> <272083.patch.395fc06431dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272083#discussion_r1415813232
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/README.md b/lib/README.md
> @@ -36,6 +36,64 @@ The [module system](https://nixos.org/manual/nixpkgs/#module-system) spans multi
> [...]
> +
> +  Clearly describe why the change is necessary and its use cases.
> +
> +  Make sure that the change benefits the user more than the added mental effort of looking it up and keeping track of its definition.
> +  If the same can be done with the existing interface,
> +  consider just updating the documentation with more examples and links.
> +  This is also known as the [Fairbairn Threshold](https://wiki.haskell.org/Fairbairn_threshold).
> +

```suggestion
  Through this principle we avoid the human cost of duplicated functionality in an overly large library.

```
