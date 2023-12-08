From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 08 Dec 2023 19:27:49 +0000
Message-ID: <266102.rc1420932123@nixpkgs.nixlore.dev>
In-Reply-To: <266102.rc1420841989@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.rc1420841989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1420932123
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = with lib; {
> +    description = "WiFi password sharing via QR codes";
> +    homepage = "https://github.com/kokoye2007/wifi-qr";
> +    license = with licenses; [ gpl3Plus ];

The [vendored Debian packaging says GPL3 or later](https://github.com/kokoye2007/wifi-qr/blob/821892001f735dc250a549ea36329cdc767db9c9/src/debian/copyright#L9).
