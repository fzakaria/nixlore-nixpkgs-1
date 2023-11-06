From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.mirrorFunctionArgs: init
Date: Mon, 06 Nov 2023 23:07:45 +0000
Message-ID: <265710.rc1384156036@nixpkgs.nixlore.dev>
In-Reply-To: <265710.patch.a16319908e7b@nixpkgs.nixlore.dev>
References: <265710@nixpkgs.nixlore.dev> <265710.patch.a16319908e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265710#discussion_r1384156036
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -448,6 +448,39 @@ rec {
> [...]
> +   */
> +  copyFunctionArgs =
> +    # Function to provide the argument metadata
> +    f:
> +    let
> +      fArgs = functionArgs f;
> +    in
> +    # Function to set the argument metadata to

Side note: This doesn't render in nixdoc right now, but I think we can keep it anyways
