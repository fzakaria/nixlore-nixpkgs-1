From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-meta: rename to mihomo
Date: Tue, 09 Jan 2024 04:12:52 +0000
Message-ID: <271658.rc1445607282@nixpkgs.nixlore.dev>
In-Reply-To: <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
References: <271658@nixpkgs.nixlore.dev> <271658.patch.c1ddba9c47b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271658#discussion_r1445607282
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "with_gvisor"
> +  ];
> +
> +  # network required
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A simple Python Pydantic model for Honkai: Star Rail; former clash-meta";

Mihomo's **main** branch is just to avoid China government's censorship, really main branch is [Alpha Branch](https://github.com/MetaCubeX/mihomo/tree/Alpha), so description would better be "Another Clash Kernel." or others?
