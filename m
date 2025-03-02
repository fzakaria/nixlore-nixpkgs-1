From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uniex: init at 0.1.6
Date: Sun, 02 Mar 2025 08:18:58 +0000
Message-ID: <371096.rc1976567639@nixpkgs.nixlore.dev>
In-Reply-To: <371096.rc1964585071@nixpkgs.nixlore.dev>
References: <371096@nixpkgs.nixlore.dev> <371096.rc1964585071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371096#discussion_r1976567639
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniex/package.nix b/pkgs/by-name/un/uniex/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-JC8ihhdogyeeQ6BaLDoxzQ5VnK9zQ+Mc2Z68z4WvcE8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

Can you (any) please give me some more details on this advice?

With my other projects I use successfully the work of your update-bot: https://github.com/r-ryantm,
without any pkg local infrastructure, hooks or scripts needed within package.nix.

Example application opnborg:
automatic bot changes -> https://github.com/NixOS/nixpkgs/commit/1b7f3f7963714272fa67be4d7cf183e223b0a9e2 , https://github.com/NixOS/nixpkgs/commit/ff136653ef9a554edd784e9c3f4292d4cece6d0c , ... 

I always try to keep the package.nix as small as possible.
Hope to make maintenance, reviews and future updates as painless as possible for anyone.
