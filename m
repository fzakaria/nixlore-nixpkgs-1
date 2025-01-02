From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Thu, 02 Jan 2025 19:23:02 +0000
Message-ID: <369776.rc1901190883@nixpkgs.nixlore.dev>
In-Reply-To: <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.patch.adbc2b154804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1901190883
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -52,10 +52,101 @@ let
> [...]
> +    :::
> +
> +    Common real world usages are:
> +    - Ordering the dependent phases of `system.activationScripts`
> +    - Ordering the dependent phases of `system.userActivationScripts`
> +
> +    :::{.example}
> +    ## `lib.stringsWithDeps.textClosureList` real world example

Not sure how this is a real-world example. There's exactly one instance of this function being used in Nixpkgs, and this particular example just makes a bunch of sentences in a certain order.
