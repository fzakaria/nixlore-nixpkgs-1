From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Fri, 29 Nov 2024 23:19:24 +0000
Message-ID: <360236.rc1863988440@nixpkgs.nixlore.dev>
In-Reply-To: <360236.rc1863973010@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.rc1863973010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1863988440
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -42,10 +44,10 @@ stdenv.mkDerivation rec {
> [...]
> -    homepage = "https://github.com/siduck76/st";
> -    description = "Fork of st with many add-ons";
> +    homepage = "https://github.com/siduck/st";
> +    description = "snazzy terminal (suckless + beautiful)";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.linux;

I don't know why I thought they were the original maintainer.
Thanks for review.
