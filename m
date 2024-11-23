From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sliding-sync: improve assertion/deprecation message
Date: Sat, 23 Nov 2024 21:20:03 +0000
Message-ID: <355938.rc1855270981@nixpkgs.nixlore.dev>
In-Reply-To: <355938.rc1855223044@nixpkgs.nixlore.dev>
References: <355938@nixpkgs.nixlore.dev> <355938.rc1855223044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355938#discussion_r1855270981
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -90,7 +90,7 @@ in
>      (mkRemovedOptionModule [ "services" "mailpile" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "marathon" ] "The corresponding package was removed from nixpkgs.")
>      (mkRemovedOptionModule [ "services" "mathics" ] "The Mathics module has been removed")
> -    (mkRemovedOptionModule [ "services" "matrix-sliding-sync" ] "The matrix-sliding-sync package has been removed, since matrix-synapse incorporated its functionality")
> +    (mkRemovedOptionModule [ "services" "matrix-sliding-sync" ] "The matrix-sliding-sync package has been removed, since matrix-synapse incorporated its functionality. Simply remove `services.sliding-sync` from your NixOS Configuration, and the `.well-known` record for `org.matrix.msc3575.proxy` from your webserver")

Didn't expect anyone to take it seriously but I love it :heart:
