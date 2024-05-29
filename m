From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: do not use DynamicUser
Date: Wed, 29 May 2024 22:40:37 +0000
Message-ID: <315697.rc1619546500@nixpkgs.nixlore.dev>
In-Reply-To: <315697.rc1619540523@nixpkgs.nixlore.dev>
References: <315697@nixpkgs.nixlore.dev> <315697.rc1619540523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315697#discussion_r1619546500
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -48,6 +48,14 @@ in {
>        ];
>      };
>  
> +    users = {

Added and amended 👍
