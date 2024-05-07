From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Tue, 07 May 2024 19:54:12 +0000
Message-ID: <306457.rc1592989731@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1592989731
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -674,5 +680,5 @@ in
>    };
>  
>    meta.doc = ./forgejo.md;
> -  meta.maintainers = with lib.maintainers; [ bendlas emilylange ];
> +  meta.maintainers = with lib.maintainers; [ bendlas emilylange pyrox0 ];

Feel free to add yourself to `pkgs.forgejo` as well if you want (you asked in https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2073922593).

But please do so in another commit.
Atomic git commits and all.
You can use the same commit for `nixos/forgejo` and `forgejo` though, imho :)
