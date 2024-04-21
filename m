From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 21 Apr 2024 15:34:52 +0000
Message-ID: <301039.rc1573827150@nixpkgs.nixlore.dev>
In-Reply-To: <301039.rc1564613818@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.rc1564613818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1573827150
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -202,6 +202,12 @@ merging is handled.
>  
>  :   A string. Multiple definitions are concatenated with a colon `":"`.
>  
> +`types.hexStr`
> +
> +:   A hexadecimal value represented as string. The type only allows lowercase

>  Half bytes seem like a mistake we should catch.

Uh, I think we might be talking past each other. I this is a string of hex (as in characters representing hex numbers) and not a byte sequence of hex data. So you don't really have half bytes :eyes:
