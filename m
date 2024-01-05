From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Fri, 05 Jan 2024 01:07:37 +0000
Message-ID: <278750.rc1442411137@nixpkgs.nixlore.dev>
In-Reply-To: <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.patch.5ec01e69b483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442411137
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    automake
> +    libtool
> +    tre
> +  ];
> +
> +  postPatch = ''
> +    sed -i \
> +      -e 's|#define\s*SCALPEL_DEFAULT_CONFIG_FILE\s.*"scalpel.conf"|#define SCALPEL_DEFAULT_CONFIG_FILE "${placeholder "out"}/share/scalpel/scalpel.conf"|' \

Just to know:
This config file can be overridden?
