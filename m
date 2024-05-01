From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gema: init at 2.0
Date: Wed, 01 May 2024 05:54:02 +0000
Message-ID: <308152.rc1585915272@nixpkgs.nixlore.dev>
In-Reply-To: <308152.rc1585902172@nixpkgs.nixlore.dev>
References: <308152@nixpkgs.nixlore.dev> <308152.rc1585902172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308152#discussion_r1585915272
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gema/package.nix b/pkgs/by-name/ge/gema/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "General purpose text processing utility based on the concept of pattern matching. It reads an input file and copies it to an output file transforming the data as specified by the patterns defined by the user.";
> +    homepage = "https://gema.sourceforge.net/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ quag ];
> +    platforms = lib.platforms.unix;
> +    mainProgram = "gema";

Done.
