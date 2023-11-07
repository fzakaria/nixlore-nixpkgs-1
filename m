From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.mirrorFunctionArgs: init
Date: Tue, 07 Nov 2023 01:29:31 +0000
Message-ID: <265710.rc1384234755@nixpkgs.nixlore.dev>
In-Reply-To: <265710.rc1384156036@nixpkgs.nixlore.dev>
References: <265710@nixpkgs.nixlore.dev> <265710.rc1384156036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265710#discussion_r1384234755
X-GitHub-Login: ShamrockLee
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

I noticed that, too. It would be fine as long as the function description doesn't depend on the argument name used here.

Nevertheless, I do hope that the second one could get rendered in the future.
