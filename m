From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 10:52:32 +0000
Message-ID: <329074.rc1686358878@nixpkgs.nixlore.dev>
In-Reply-To: <329074.rc1686200437@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev> <329074.rc1686200437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#discussion_r1686358878
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>      makeWrapper "${nodejs}/bin/node" "$out/bin/typescript-language-server" \
>        --add-flags "$out/lib/node_modules/typescript-language-server/lib/cli.mjs"
>  
> +    ${lndir}/bin/lndir ${typescript} $out

regardless, that does sound like it makes more sense than linking it

So, cool with me. IDK how to add it to my commit tho XD
