From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2, rename, reformat, add NIST tests
Date: Sun, 07 Jul 2024 18:36:54 +0000
Message-ID: <325294.rc1667743745@nixpkgs.nixlore.dev>
In-Reply-To: <325294.rc1667734999@nixpkgs.nixlore.dev>
References: <325294@nixpkgs.nixlore.dev> <325294.rc1667734999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325294#discussion_r1667743745
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +      lgpl3Only
> +    ];
> +    maintainers = with maintainers; [
> +      kiike
> +      ericsagnes
> +      lovesegfault
> +    ];
> +    platforms = platforms.all;

Quoting the homepage:
> It is known to work on Linux, BSD, many proprietary Unixes, macOS, and Windows, among others.

So `platforms.all` might be adequate. I wouldn't mind setting it to `platforms.unix` though.
