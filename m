From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: init at 0-unstable-2024-05-29
Date: Sun, 02 Jun 2024 12:28:29 +0000
Message-ID: <315575.rc1623400390@nixpkgs.nixlore.dev>
In-Reply-To: <315575.patch.e897944fded7@nixpkgs.nixlore.dev>
References: <315575@nixpkgs.nixlore.dev> <315575.patch.e897944fded7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315575#discussion_r1623400390
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [
> +    cairo
> +    glib
> +    poppler
> +  ];
> +

Have you tried `strictDeps = true;`?
