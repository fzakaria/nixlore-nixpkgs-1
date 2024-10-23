From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 23 Oct 2024 17:24:18 +0000
Message-ID: <337116.rc1813227277@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1812163959@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1812163959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1813227277
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      cc-by-sa-20
> +      cc-by-sa-30
> +      cc0
> +      gpl3
> +      ofl
> +      publicDomain
> +    ];
> +    platforms = lib.platforms.linux;

There is theoretical support for macOS, but i dont currently have access to a mac, so if i added the macOS dependencies i would not be confident that it would run.
FreeBSD could work fine in theory, but *BSD are not platforms that are mentioned as supported or tested.
I dont want to advertise support for platforms that are likely broken, but if them breaking isnt a blocker, setting platforms to unix would be an option.
