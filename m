From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyrd: add darwin platform
Date: Sun, 23 Jun 2024 21:32:07 +0000
Message-ID: <322036.rc1650189516@nixpkgs.nixlore.dev>
In-Reply-To: <322036.patch.50ca22287a1b@nixpkgs.nixlore.dev>
References: <322036@nixpkgs.nixlore.dev> <322036.patch.50ca22287a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322036#discussion_r1650189516
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>      downloadPage = "http://pessimization.com/software/wyrd/";
>      license = licenses.gpl2Only;
>      maintainers = [ maintainers.prikhi ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
