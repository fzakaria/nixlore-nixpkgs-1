From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Wed, 03 Jan 2024 23:10:09 +0000
Message-ID: <277935.rc1441075392@nixpkgs.nixlore.dev>
In-Reply-To: <277935.rc1440439908@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.rc1440439908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1441075392
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        lib.makeSearchPath "/lib/girepository-1.0" [
> +          gtk3
> +          pango.out
> +          harfbuzz
> +          gdk-pixbuf
> +          at-spi2-atk
> +        ]
> +      }

I like to put such lists on `let` blocks so that the bash code looks more readable and to make the separation clearer.

But it's my personal nitpick - and I am not very interested on pursuing such [beautification wars](https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873501290) stuffed with arguments based on secret knowledge from minds I can't read.
