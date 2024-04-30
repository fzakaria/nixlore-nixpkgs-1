From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync 3.8.7.50516 -> 3.9.1.60010 | insync-emblem-icons: init at 3.8.7.50516 | insync-nautilus: fixes
Date: Tue, 30 Apr 2024 12:18:05 +0000
Message-ID: <305780.rc1584701706@nixpkgs.nixlore.dev>
In-Reply-To: <305780.rc1574652352@nixpkgs.nixlore.dev>
References: <305780@nixpkgs.nixlore.dev> <305780.rc1574652352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305780#discussion_r1584701706
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-emblem-icons/package.nix b/pkgs/by-name/in/insync-emblem-icons/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "https://web.archive.org/web/20240409081214/${builtins.elemAt urls 0}"
> +    ];
> +    hash = "sha256-uALaIxETEEkjDTx331uIsb4VswWk2K0dGuDMYH8v5U8=";
> +  };
> +
> +  nativeBuildInputs = [ dpkg ];
> +
> +  unpackPhase = ''

done
