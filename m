From: "NTBBloodbath" <NTBBloodbath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sat, 01 Feb 2025 23:30:58 +0000
Message-ID: <377064.rc1938365261@nixpkgs.nixlore.dev>
In-Reply-To: <377064.rc1938333634@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.rc1938333634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938365261
X-GitHub-Login: NTBBloodbath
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

and there will be no need to modify anything other than the `installPhase` with the executable produced for macos in case the `hostPlatform` is macos, correct?
