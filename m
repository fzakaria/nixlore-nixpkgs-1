From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sun, 22 Sep 2024 18:59:28 +0000
Message-ID: <331598.rc1770614725@nixpkgs.nixlore.dev>
In-Reply-To: <331598.rc1748823954@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.rc1748823954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1770614725
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "apply-patches"
> +    "module"
> +  ];
> +
> +  makeFlags =
> +    kernel.makeFlags
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}";

Sorry, didn't see the notification. Yes, it was resolved.
