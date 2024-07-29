From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-cachyos: init at 6.6.43/6.10.2
Date: Mon, 29 Jul 2024 21:38:47 +0000
Message-ID: <330917.rc1695996058@nixpkgs.nixlore.dev>
In-Reply-To: <330917.rc1695847484@nixpkgs.nixlore.dev>
References: <330917@nixpkgs.nixlore.dev> <330917.rc1695847484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330917#discussion_r1695996058
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/cachyos-kernels.nix b/pkgs/os-specific/linux/kernel/cachyos-kernels.nix
> @@ -0,0 +1,155 @@
> [...]
> +      NO_HZ_IDLE = null;
> +      CONTEXT_TRACKING_FORCE = null;
> +      NO_HZ_FULL_NODEF = yes;
> +      NO_HZ_FULL = yes;
> +      NO_HZ = yes;
> +      NO_HZ_COMMON = yes;
> +      CONTEXT_TRACKING = yes;
> +

To be honest I'm hesitant to deviate too far from the NixOS defaults when Cachy doesn't explicitly do things differently, but I guess I can reach out to someone from their project and see what they think.
