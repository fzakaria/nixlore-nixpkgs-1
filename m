From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Wed, 04 Sep 2024 17:11:41 +0000
Message-ID: <337116.rc1744151738@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1730256103@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1730256103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1744151738
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    })
> +  ];
> +  meta = {
> +    description = "A breathtaking 3D space game in the rings of Jupiter";
> +    homepage = "https://yunicode.itch.io/outgly";
> +    downloadPage = "https://codeberg.org/outfly/outfly/releases";
> +    changelog = "https://codeberg.org/outfly/outfly/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

Thanks for weighing in. after talking to the author i will wait for the next release, which should resolve the licensing problematic
