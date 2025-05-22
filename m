From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] learn6502: init at 0.2.0
Date: Thu, 22 May 2025 07:30:27 +0000
Message-ID: <409659.rc2101847535@nixpkgs.nixlore.dev>
In-Reply-To: <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
References: <409659@nixpkgs.nixlore.dev> <409659.patch.1b4bae067e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409659#discussion_r2101847535
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/learn6502/package.nix b/pkgs/by-name/le/learn6502/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    gtksourceview5
> +    wrapGAppsHook4
> +    desktop-file-utils
> +    pkg-config
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  buildInputs = [ gjs ];

This program also looks like libadwaita but you've not added it yet
