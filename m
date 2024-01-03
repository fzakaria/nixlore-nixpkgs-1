From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeplane: 1.9.14 -> 1.11.8
Date: Wed, 03 Jan 2024 14:41:15 +0000
Message-ID: <275479.rc1440530627@nixpkgs.nixlore.dev>
In-Reply-To: <275479.rc1440526812@nixpkgs.nixlore.dev>
References: <275479@nixpkgs.nixlore.dev> <275479.rc1440526812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275479#discussion_r1440530627
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freeplane/default.nix b/pkgs/applications/misc/freeplane/default.nix
> @@ -43,80 +66,88 @@ let
> [...]
>      homepage = "https://freeplane.org/";
>      license = licenses.gpl2Plus;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ chaduffy ];
> +    # platforms = platforms.linux;
> +    maintainers = with maintainers; [
> +      chaduffy
> +    ];

seems to be some auto formatting. Was already in the commit by @charles-dyfis-net
