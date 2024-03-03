From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: init at 469d
Date: Sun, 03 Mar 2024 03:52:10 +0000
Message-ID: <292888.rc1510160446@nixpkgs.nixlore.dev>
In-Reply-To: <292888.patch.91797cc88085@nixpkgs.nixlore.dev>
References: <292888@nixpkgs.nixlore.dev> <292888.patch.91797cc88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292888#discussion_r1510160446
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    };
> +
> +    buildInputs = [
> +      innoextract
> +    ];
> +
> +    unpackPhase = ''
> +      innoextract --extract --exclude-temp "$src"

If you know how this works/can be used, it'd be great to have a generic setup-hook.sh for this package.
