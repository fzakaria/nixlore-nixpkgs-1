From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sat, 01 Feb 2025 23:38:53 +0000
Message-ID: <377064.rc1938366222@nixpkgs.nixlore.dev>
In-Reply-To: <377064.rc1938333634@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.rc1938333634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938366222
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    inherit description;
> +    homepage = "https://penpot.app";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ ntbbloodbath ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

`electron.meta.platforms` is (currently) set to `lib.platforms.linux`, so you do not have to worry about MacOS.
(I've never used nix on MacOS and I don't own an Apple Device, so I am not sure what has to be done to make it compatible.)
