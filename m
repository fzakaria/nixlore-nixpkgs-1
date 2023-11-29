From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap.mes: 0.24.2 -> 0.25
Date: Wed, 29 Nov 2023 16:46:17 +0000
Message-ID: <268839.rc1409588829@nixpkgs.nixlore.dev>
In-Reply-To: <268839.patch.e88693d8e432@nixpkgs.nixlore.dev>
References: <268839@nixpkgs.nixlore.dev> <268839.patch.e88693d8e432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268839#discussion_r1409588829
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/sources.nix
> @@ -2,21 +2,1059 @@
> [...]
> +      "lib/linux/setgid.c"
> +      "lib/linux/settimer.c"
> +      "lib/linux/setuid.c"
> +      "lib/linux/signal.c"
> +      "lib/linux/sigprogmask.c"
> +      "lib/linux/symlink.c"
> +    ];
> +    mes_SOURCES = [

Beautiful. Will make the diff next time very nice.
