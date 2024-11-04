From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libratbag: 0.17 -> 0.18; piper: 0.7 -> 0.8; format with nixfmt
Date: Mon, 04 Nov 2024 01:06:10 +0000
Message-ID: <345782.rc1827111682@nixpkgs.nixlore.dev>
In-Reply-To: <345782.r2411997029@nixpkgs.nixlore.dev>
References: <345782@nixpkgs.nixlore.dev> <345782.r2411997029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345782#discussion_r1827111682
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libratbag/default.nix b/pkgs/os-specific/linux/libratbag/default.nix
> @@ -1,36 +1,72 @@
> [...]
> -    homepage    = "https://github.com/libratbag/libratbag";
> -    license     = licenses.mit;
> -    maintainers = with maintainers; [ mvnetbiz ];
> -    platforms   = platforms.linux;
> +    homepage = "https://github.com/libratbag/libratbag";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ mvnetbiz ];
> +    platforms = lib.platforms.linux;

Please separate any refactors from the auto format.
