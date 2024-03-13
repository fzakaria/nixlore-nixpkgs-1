From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.lists migrate to doc-comments
Date: Wed, 13 Mar 2024 02:08:44 +0000
Message-ID: <294257.rc1522381899@nixpkgs.nixlore.dev>
In-Reply-To: <294257.patch.3f83246d2769@nixpkgs.nixlore.dev>
References: <294257@nixpkgs.nixlore.dev> <294257.patch.3f83246d2769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294257#discussion_r1522381899
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -481,48 +1007,101 @@ rec {
> [...]
> +    ```
>  
> -     Example:
> -       zipLists [ 1 2 ] [ "a" "b" ]
> -       => [ { fst = 1; snd = "a"; } { fst = 2; snd = "b"; } ]
> +    :::
>    */
>    zipLists = zipListsWith (fst: snd: { inherit fst snd; });

No inputs were added because of the currying
