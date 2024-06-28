From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Fri, 28 Jun 2024 14:36:12 +0000
Message-ID: <312900.rc1658856141@nixpkgs.nixlore.dev>
In-Reply-To: <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1658856141
X-GitHub-Login: Aleksanaa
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

Missing `mainProgram`
