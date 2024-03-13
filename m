From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.32.2 -> 0.33.0
Date: Wed, 13 Mar 2024 14:17:25 +0000
Message-ID: <295539.rc1523343960@nixpkgs.nixlore.dev>
In-Reply-To: <295539.rc1523265017@nixpkgs.nixlore.dev>
References: <295539@nixpkgs.nixlore.dev> <295539.rc1523265017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295539#discussion_r1523343960
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3030,6 +3030,7 @@ with pkgs;
>        UniformTypeIdentifiers
>        UserNotifications
>      ;
> +    buildGoModule = buildGo122Module;

I just did as in other packages but yes I also prefer to move it.
