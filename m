From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:09:33 +0000
Message-ID: <318525.rc1665887789@nixpkgs.nixlore.dev>
In-Reply-To: <318525.rc1663614778@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.rc1663614778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665887789
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,114 @@
> [...]
> -    maintainers = with maintainers; [ zendo ];
> +  meta = {
> +    description = "Clash Meta GUI based on Tauri, Continuation of Clash Verge";
> +    homepage = "https://github.com/clash-verge-rev/clash-verge-rev";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
>      mainProgram = "clash-verge";
> +    maintainers = with lib.maintainers; [ zendo ];

done.
