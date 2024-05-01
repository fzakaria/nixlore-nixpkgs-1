From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud29: init at 29.0.0, nextcloud27: 27.1.8 -> 27.1.9, nextcloud28: 28.0.4 -> 28.0.5
Date: Wed, 01 May 2024 09:04:30 +0000
Message-ID: <306595.rc1586045303@nixpkgs.nixlore.dev>
In-Reply-To: <306595.rc1585599860@nixpkgs.nixlore.dev>
References: <306595@nixpkgs.nixlore.dev> <306595.rc1585599860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306595#discussion_r1586045303
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
> @@ -22,4 +22,4 @@ foldl
>      };
>    })
>  { }
> -  [ 26 27 28 ]
> +  [ 26 27 28 29 ]

Good catch, fixed.
