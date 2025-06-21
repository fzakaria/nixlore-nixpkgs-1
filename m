From: "TigerGorilla2" <TigerGorilla2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amd-debug-tools: init at 0.2.3 & pythonPackges.cysystemd: init at 2.0.1
Date: Sat, 21 Jun 2025 11:46:22 +0000
Message-ID: <418446.rc2160015563@nixpkgs.nixlore.dev>
In-Reply-To: <418446.patch.47ae7de7b23a@nixpkgs.nixlore.dev>
References: <418446@nixpkgs.nixlore.dev> <418446.patch.47ae7de7b23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418446#discussion_r2160015563
X-GitHub-Login: TigerGorilla2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    acpica-tools
> +    ethtool
> +    fwupd
> +    libdisplay-info
> +    util-linux
> +  ];
> +
> +  meta = {

I'd say there isn't a main program of the three (`amd-s2idle`, `amd-pstate`, and `amd-bios`) and then mainProgram should not be set, right? At best I'd guess that `amd-s2idle` is  the most used of the three.
