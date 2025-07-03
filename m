From: "Lilacious" <Lilacious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: 1.1.6 -> 1.2.0
Date: Thu, 03 Jul 2025 17:44:23 +0000
Message-ID: <422155.rc2183385497@nixpkgs.nixlore.dev>
In-Reply-To: <422155.rc2183360870@nixpkgs.nixlore.dev>
References: <422155@nixpkgs.nixlore.dev> <422155.rc2183360870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422155#discussion_r2183385497
X-GitHub-Login: Lilacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-tui/package.nix b/pkgs/by-name/s-/s-tui/package.nix
> @@ -2,26 +2,34 @@
> [...]
> -    psutil
> -  ];
> +  propagatedBuildInputs =
> +    with python3Packages;
> +    [
> +      urwid
> +      psutil
> +    ]

No worries! :)
