From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/haskus-utils-variant: do not run tests
Date: Fri, 26 Jul 2024 09:58:40 +0000
Message-ID: <330128.rc1692822015@nixpkgs.nixlore.dev>
In-Reply-To: <330128.rc1692807237@nixpkgs.nixlore.dev>
References: <330128@nixpkgs.nixlore.dev> <330128.rc1692807237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330128#discussion_r1692822015
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -125,6 +125,9 @@ self: super: {
>    ### END HASKELL-LANGUAGE-SERVER SECTION ###
>    ###########################################
>  
> +  # needed for ghcup
> +  haskus-utils-variant = dontCheck super.haskus-utils-variant;

I was going to do the same PR yesterday, and opened this issue: https://github.com/haskus/packages/issues/54

I suggest linking it in a comment above this line.
