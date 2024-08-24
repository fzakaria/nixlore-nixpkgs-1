From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sat, 24 Aug 2024 13:55:32 +0000
Message-ID: <305392.rc1729994914@nixpkgs.nixlore.dev>
In-Reply-To: <305392.patch.dd1c4a7849e5@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev> <305392.patch.dd1c4a7849e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#discussion_r1729994914
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/ghc-settings-edit/ghc-settings-edit.lhs b/pkgs/development/tools/haskell/ghc-settings-edit/ghc-settings-edit.lhs
> @@ -0,0 +1,109 @@
> [...]
> +the settings file needs to be changed so that the correct tools are used in the
> +final installation. The GHC build system itself doesn't allow for this due to
> +its somewhat peculiar bootstrapping mechanism.
> +
> +This tool was originally written by sternenseemann and is licensed under the MIT
> +license (as is nixpkgs) as well as the BSD 3 Clause license since it incorporates
> +some code from GHC. It is primarily intended for use in nixpkgs, so it should be
> +considered unstabile: No guarantees about the stability of its command line

```suggestion
considered unstable: No guarantees about the stability of its command line
```
