From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Tue, 07 May 2024 20:05:31 +0000
Message-ID: <306457.rc1593004923@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1592989731@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1592989731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1593004923
X-GitHub-Login: pyrox0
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

Removed from the first commit and made another commit adding myself to both.
