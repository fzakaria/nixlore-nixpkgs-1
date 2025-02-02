From: "NTBBloodbath" <NTBBloodbath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sun, 02 Feb 2025 00:02:31 +0000
Message-ID: <377064.rc1938369081@nixpkgs.nixlore.dev>
In-Reply-To: <377064.rc1938333634@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.rc1938333634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938369081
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

alright, I've used it instead and I'll add the macos logic as soon as I can have access to my macbook again and try it there. Thanks for the heads-up.
