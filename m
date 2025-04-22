From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Tue, 22 Apr 2025 07:38:23 +0000
Message-ID: <400369.rc2053520608@nixpkgs.nixlore.dev>
In-Reply-To: <400369.rc2051794552@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev> <400369.rc2051794552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#discussion_r2053520608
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

Right I hear you and fully agree. I'll write a post describing precisely what has been done so far to fix this issue at the end of the day, with screenshots and detailed explanation so we can decide what to do about this.
