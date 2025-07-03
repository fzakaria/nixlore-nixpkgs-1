From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: init at 2.0.0
Date: Thu, 03 Jul 2025 03:40:56 +0000
Message-ID: <421385.rc2181578150@nixpkgs.nixlore.dev>
In-Reply-To: <421385.rc2179436307@nixpkgs.nixlore.dev>
References: <421385@nixpkgs.nixlore.dev> <421385.rc2179436307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421385#discussion_r2181578150
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tt-kmd/default.nix b/pkgs/os-specific/linux/tt-kmd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    install -D tenstorrent.ko $out/lib/modules/${kernel.modDirVersion}/extra/tensorrent.ko
> +    mkdir -p $out/lib/udev/rules.d
> +    cp udev-50-tenstorrent.rules $out/lib/udev/rules.d/50-tenstorrent.rules
> +  '';
> +
> +  meta = {
> +    description = "Tenstorrent Kernel Module";
> +    homepage = "https://tenstorrent.com";

Changed it to the repo.
