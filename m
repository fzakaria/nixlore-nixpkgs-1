From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: init at 1.34.2
Date: Sat, 09 Nov 2024 13:43:17 +0000
Message-ID: <354111.rc1835375917@nixpkgs.nixlore.dev>
In-Reply-To: <354111.rc1835328490@nixpkgs.nixlore.dev>
References: <354111@nixpkgs.nixlore.dev> <354111.rc1835328490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354111#discussion_r1835375917
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs =
> +    [
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      # fix for: https://github.com/NixOS/nixpkgs/issues/272156
> +      apple-sdk_11
> +    ];

I can try to find time tonight. A family medical issue has had me away from the computer almost entirely.
