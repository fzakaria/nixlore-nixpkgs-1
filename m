From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Fri, 18 Apr 2025 06:10:20 +0000
Message-ID: <399462.rc2050108275@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#discussion_r2050108275
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
> @@ -115,7 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      homepage = "https://redis.io";
>      description = "Open source, advanced key-value store";
> -    license = lib.licenses.bsd3;
> +    license = with lib.licenses; [
> +      bsd3

AFAIU bsd3 was _replaced_ with sspl(&rsal): https://redis.io/blog/redis-adopts-dual-source-available-licensing/
