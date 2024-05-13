From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.matchAttrTag: init
Date: Mon, 13 May 2024 17:12:44 +0000
Message-ID: <304328.rc1598797109@nixpkgs.nixlore.dev>
In-Reply-To: <304328.rc1566256409@nixpkgs.nixlore.dev>
References: <304328@nixpkgs.nixlore.dev> <304328.rc1566256409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304328#discussion_r1598797109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1726,6 +1728,75 @@ rec {
> [...]
> +    }
> +    => error: test: Value has not exactly one tag: [ "n" "s" ]
> +    ```
> +
> +    :::
> +  */
> +  matchAttrTag =
> +    context: value: handlers:

I guess if we go for https://github.com/NixOS/nixpkgs/pull/304328#discussion_r1598758011 this won't be a problem anymore :D
