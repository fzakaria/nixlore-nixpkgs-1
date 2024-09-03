From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: enable on unix platforms
Date: Tue, 03 Sep 2024 09:20:53 +0000
Message-ID: <339149.rc1741727574@nixpkgs.nixlore.dev>
In-Reply-To: <339149.rc1741504925@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev> <339149.rc1741504925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149#discussion_r1741727574
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -61,7 +61,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/rossmacarthur/sheldon";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ seqizz ];
> -    platforms = platforms.linux;

@jopejoe1 

Thank you for your review.
I think `platforms.unix` is better because sheldon has binary releases for linux and mac.
I will try building again with this fix.
