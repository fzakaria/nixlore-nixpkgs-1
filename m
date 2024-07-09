From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Tue, 09 Jul 2024 09:35:41 +0000
Message-ID: <312900.rc1670136550@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1658856141@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1658856141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1670136550
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${version}";
> +    description = "A free I2C EEPROM programmer tool for CH341A device";
> +    homepage = "https://github.com/bigbigmdm/IMSProg";
> +    license = with licenses; [ gpl3Plus gpl2Plus lgpl21Only ];
> +    maintainers = with maintainers; [ wucke13 ];
> +    platforms = platforms.unix;

Thanks for the pointer, fixed with 5ce8db90a86534f5dadfdeeee466dfe4c4e6619c
