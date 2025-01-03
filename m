From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: init at 4.8.2.3; nixos/programs/amnezia-vpn: init
Date: Fri, 03 Jan 2025 08:51:28 +0000
Message-ID: <367972.rc1901578017@nixpkgs.nixlore.dev>
In-Reply-To: <367972.rc1901320315@nixpkgs.nixlore.dev>
References: <367972@nixpkgs.nixlore.dev> <367972.rc1901320315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367972#discussion_r1901578017
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    owner = "amnezia-vpn";
> +    repo = "amnezia-client";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-bCWPyRW2xnnopcwfPHgQrdP85Ct0CDufJRQ1PvCAiDE=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./patches/router.patch ];

done
