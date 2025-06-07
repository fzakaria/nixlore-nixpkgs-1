From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seppo: init at 0-unstable-2025-06-03
Date: Sat, 07 Jun 2025 21:40:04 +0000
Message-ID: <414848.rc2134173631@nixpkgs.nixlore.dev>
In-Reply-To: <414848.patch.1c5e7b668417@nixpkgs.nixlore.dev>
References: <414848@nixpkgs.nixlore.dev> <414848.patch.1c5e7b668417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414848#discussion_r2134173631
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seppo/package.nix b/pkgs/by-name/se/seppo/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    uucp
> +    uuidm
> +    uunf
> +    uutf
> +    x509
> +    xmlm
> +  ];
> +}

You'll need to add a meta
