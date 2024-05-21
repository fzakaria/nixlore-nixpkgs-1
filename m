From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: init lib.generators reference documentation
Date: Tue, 21 May 2024 19:57:28 +0000
Message-ID: <312407.rc1608884933@nixpkgs.nixlore.dev>
In-Reply-To: <312407.patch.793ed729f2cf@nixpkgs.nixlore.dev>
References: <312407@nixpkgs.nixlore.dev> <312407.patch.793ed729f2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312407#discussion_r1608884933
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -559,44 +740,55 @@ ${expr "" v}
> [...]
> +    Generates JSON from an arbitrary (non-function) value.
> +    For more information see the documentation of the builtin.
>  
> -in
> -
> -# Everything in this attrset is the public interface of the file.
> -{
> -  inherit

Inheriting the names here breaks the source position tracking of `unsafeGetAttrPos`. Although nixdoc may support getting the correct comments. All source positions will link to the same position. That's why i changed the files overall format.
