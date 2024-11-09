From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 16:45:02 +0000
Message-ID: <354543.rc1835447027@nixpkgs.nixlore.dev>
In-Reply-To: <354543.r2425472897@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.r2425472897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835447027
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerd-fonts/update.js b/pkgs/by-name/ne/nerd-fonts/update.js
> @@ -0,0 +1,72 @@
> [...]
> +            url: url,
> +            sha256: sha256,
> +        });
> +    });
> +
> +    (() => {
> +        let f = std.open(PKGS_INFO_FILENAME, "w");
> +        f.puts(JSON.stringify(pkgsInfo));

Maybe this shouldn't matter a lot, but I think it would have been slightly nicer to have The "Reserved Font Name" as a key of each JSON object?
