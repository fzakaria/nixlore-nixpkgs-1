From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Fri, 18 Apr 2025 06:14:06 +0000
Message-ID: <399462.rc2050112427@nixpkgs.nixlore.dev>
In-Reply-To: <399462.rc2050108275@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev> <399462.rc2050108275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#discussion_r2050112427
X-GitHub-Login: ghost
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

there is no rsal
https://github.com/NixOS/nixpkgs/blob/7850571d67c4ccfb0a34598480cc002276b3c72e/lib/licenses.nix
