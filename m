From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Mon, 21 Apr 2025 20:27:30 +0000
Message-ID: <400369.rc2052957247@nixpkgs.nixlore.dev>
In-Reply-To: <400369.rc2051794552@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev> <400369.rc2051794552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#discussion_r2052957247
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -283,35 +289,35 @@ For example:
> [...]
>  : The name of the resulting image.
>  
> -*`config`* (Attribute set)
> +_`config`_ (Attribute set)
>  
>  : Introduce the parameter. Maybe you have a test to make sure `{ }` is a sensible default; then you can say: these attributes are optional; `{ }` is a valid argument.
>  
> -  `outputHash` (String; _optional_)

I guess I can mark this as resolved as I updated the current documentation before doing the formatting so that this issue won't happen again. Hope it's OK now.
