From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md4c: 0.4.8 -> 0.5.1
Date: Sat, 27 Jan 2024 11:33:38 +0000
Message-ID: <282159.rc1468446522@nixpkgs.nixlore.dev>
In-Reply-To: <282159.rc1468272567@nixpkgs.nixlore.dev>
References: <282159@nixpkgs.nixlore.dev> <282159.rc1468272567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282159#discussion_r1468446522
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/md4c/package.nix b/pkgs/by-name/md/md4c/package.nix
> @@ -57,11 +62,11 @@ stdenv.mkDerivation rec {
>          "Unicode"). See more details below.
>        - Permissive license: MD4C is available under the MIT license.
>      '';
> -    homepage = "https://github.com/mity/md4c";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ AndersonTorres ];
> +    changelog = "https://raw.githubusercontent.com/mity/md4c/${finalAttrs.src.rev}/CHANGELOG.md";

Yes, you can :)

Nothing special, I was merely trying to read the file without GitHub's automatic formatting bells and whistles, and I forgot to disconvert the link before pasting.
I will convert this.
