From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: add mkForAllItems
Date: Wed, 05 Jun 2024 21:28:44 +0000
Message-ID: <314058.rc1628463837@nixpkgs.nixlore.dev>
In-Reply-To: <314058.rc1612212562@nixpkgs.nixlore.dev>
References: <314058@nixpkgs.nixlore.dev> <314058.rc1612212562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314058#discussion_r1628463837
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1036,6 +1036,17 @@ let
> [...]
>  
> +  /*
> +    For use with options of type `attrsOf *`, `lazyAttrsOf *`, or `listOf *`.
> +    Accepts a value that is merged with every element defined elsewhere. May
> +    also accept a function that takes the attribute name or index (1-based),
> +    the result of which is used as above.
> +  */
> +  mkForAllValues = content:

Changed to `Items`.
