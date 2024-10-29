From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib/textClosures
Date: Tue, 29 Oct 2024 16:00:42 +0000
Message-ID: <351872.rc1821123849@nixpkgs.nixlore.dev>
In-Reply-To: <351872.rc1821078504@nixpkgs.nixlore.dev>
References: <351872@nixpkgs.nixlore.dev> <351872.rc1821078504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351872#discussion_r1821123849
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -46,18 +46,29 @@ let
> [...]
> +
> +    :::{.note}
> +    The interface of this function is kind of messed up, since
> +    it's way too overloaded and almost but not quite computes a
> +    topological sort of the depstrings.
> +    :::
> +  */
>    textClosureList = predefined: arg:

> it doesn't fill the formal definition of a topological sort
 Describes it maybe best.
 
 I also found `textClosureMap` to be used in the activation. Those list entries are generated from `noDepEntry` `fullDepEntry` or `packEntry` as the header suggests.  But their meaning is not explained either.
