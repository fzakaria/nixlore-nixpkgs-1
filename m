From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 3
Date: Thu, 28 Nov 2024 00:12:45 +0000
Message-ID: <335623.rc1861362631@nixpkgs.nixlore.dev>
In-Reply-To: <335623.rc1861336073@nixpkgs.nixlore.dev>
References: <335623@nixpkgs.nixlore.dev> <335623.rc1861336073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335623#discussion_r1861362631
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -229,29 +227,11 @@ in
>  
>        This sets `OMP_NUM_THREADS` to `1` in order to mitigate the issue. See
>        https://github.com/NixOS/nixpkgs/issues/240591 for more information
> -    '' // mkOption { default = true; };

On this file only, I hope!
