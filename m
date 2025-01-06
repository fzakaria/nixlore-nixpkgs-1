From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: init lib.stringsWithDeps.textClosureList
Date: Mon, 06 Jan 2025 09:57:30 +0000
Message-ID: <369776.rc1903944622@nixpkgs.nixlore.dev>
In-Reply-To: <369776.rc1901190883@nixpkgs.nixlore.dev>
References: <369776@nixpkgs.nixlore.dev> <369776.rc1901190883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369776#discussion_r1903944622
X-GitHub-Login: hsjobeki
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

I've placed a link to the nixos manual now instead. I think these examples should be placed there anyways.
