From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 03:06:33 +0000
Message-ID: <397604.rc2038730297@nixpkgs.nixlore.dev>
In-Reply-To: <397604.rc2038724236@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev> <397604.rc2038724236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#discussion_r2038730297
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
> @@ -216,7 +222,9 @@ addFlags() {
>      fi
>      set -o noglob
>      # shellcheck disable=SC2086
> -    before=($1) after=($2)

To be 100% honest with you, I have NO idea. However, that doesn't work when I tried it with an add-flags with spaces in it.
