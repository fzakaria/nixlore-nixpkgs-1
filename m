From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] splice.nix: inherit from lib
Date: Tue, 10 Sep 2024 18:13:09 +0000
Message-ID: <341067.rc1752469245@nixpkgs.nixlore.dev>
In-Reply-To: <341067.patch.a6bed593ee26@nixpkgs.nixlore.dev>
References: <341067@nixpkgs.nixlore.dev> <341067.patch.a6bed593ee26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341067#discussion_r1752469245
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -17,6 +17,20 @@
> [...]
> +    isDerivation
> +    listToAttrs
> +    makeScopeWithSplicing
> +    makeScopeWithSplicing'
> +    optional
> +    optionalAttrs
> +    splitString
> +    ;

You should be able to hoist this between the `lib:` and `pkgs:` so it's shared over a wider context, too.
