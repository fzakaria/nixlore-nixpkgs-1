From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Thu, 30 May 2024 02:50:59 +0000
Message-ID: <315411.rc1619764450@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617816541@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617816541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1619764450
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -158,6 +158,24 @@ rec {
>    */
>    replicate = n: s: concatStrings (lib.lists.replicate n s);
>  
> +  /*
> +    Remove leading and trailing whitespace from a string.
> +
> +    Whitespace is defined as any characters matching the regex
> +    `[[:space:]]`.

> Perhaps `[ \t\r\n]`?

This is done. @infinisil Let me know if you'd prefer a different approach.
