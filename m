From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-autorandr: add all linux platforms
Date: Fri, 19 Jul 2024 08:12:47 +0000
Message-ID: <328018.rc1683992677@nixpkgs.nixlore.dev>
In-Reply-To: <328018.rc1683586742@nixpkgs.nixlore.dev>
References: <328018@nixpkgs.nixlore.dev> <328018.rc1683586742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328018#discussion_r1683992677
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-autorandr/package.nix b/pkgs/by-name/sp/spice-autorandr/package.nix
> @@ -46,6 +46,6 @@ stdenv.mkDerivation  {
>      maintainers = with lib.maintainers; [
>        dmytrokyrychuk
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ "aarch64-linux" "x86_64-linux" ];

It just happened that I needed it and I could check it built just fine. 

I think it’s reasonable to assume it should work on all Linux platforms.
