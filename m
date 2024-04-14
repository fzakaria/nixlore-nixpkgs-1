From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 14 Apr 2024 10:25:56 +0000
Message-ID: <301039.rc1564613818@nixpkgs.nixlore.dev>
In-Reply-To: <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1564613818
X-GitHub-Login: roberth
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

```suggestion
:   A sequence of bytes represented as a string of hexadecimals. The type only allows lowercase
```
