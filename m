From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Thu, 04 Jan 2024 13:20:22 +0000
Message-ID: <267189.rc1441741027@nixpkgs.nixlore.dev>
In-Reply-To: <267189.rc1400556065@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev> <267189.rc1400556065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#discussion_r1441741027
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ansi.nix b/lib/ansi.nix
> @@ -0,0 +1,59 @@
> [...]
> +    # Text to encapsulate by style.
> +    text:
> +    let
> +      ansiBefore = builtins.concatStringsSep "" styles;
> +    in
> +    if text == ""
> +    then ""
> +    else "${ansiBefore}${text}${reset}";

Not sure what you mean. There is no concatenation of empty strings.
