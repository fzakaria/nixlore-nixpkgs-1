From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootloadhid
Date: Tue, 20 May 2025 16:36:31 +0000
Message-ID: <409104.rc2098425436@nixpkgs.nixlore.dev>
In-Reply-To: <409104.patch.d6fa60faf1e9@nixpkgs.nixlore.dev>
References: <409104@nixpkgs.nixlore.dev> <409104.patch.d6fa60faf1e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409104#discussion_r2098425436
X-GitHub-Login: misuzu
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

Doesn't build on darwin
```suggestion
    platforms = lib.platforms.linux;
```
