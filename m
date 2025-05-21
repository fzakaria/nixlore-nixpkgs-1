From: "TheTaoOfSu" <TheTaoOfSu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootloadhid
Date: Wed, 21 May 2025 14:18:05 +0000
Message-ID: <409104.rc2100423532@nixpkgs.nixlore.dev>
In-Reply-To: <409104.rc2098425436@nixpkgs.nixlore.dev>
References: <409104@nixpkgs.nixlore.dev> <409104.rc2098425436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409104#discussion_r2100423532
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootloadhid/package.nix b/pkgs/by-name/bo/bootloadhid/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "USB boot loader for AVR microcontrollers with at least 2 kB of boot load section, e.g. ATMega8";
> +    homepage = "https://www.obdev.at/products/vusb/bootloadhid.html";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ thetaoofsu ];
> +    mainProgram = "bootloadHID";
> +    platforms = lib.platforms.unix;

I finally managed to get a Mac VM up and running so I could fix this. It initially complained about not finding gcc, but this should now be resolved by using cc/Clang instead when building on Mac, and it builds for me. Can you confirm if it's fixed on your end?
