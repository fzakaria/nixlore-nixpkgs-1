From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 08 Dec 2023 17:49:50 +0000
Message-ID: <266102.rc1420841989@nixpkgs.nixlore.dev>
In-Reply-To: <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1420841989
X-GitHub-Login: h7x4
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

This seems to be the normal gpl 3 variant

https://github.com/kokoye2007/wifi-qr/blob/master/src/LICENSE

```suggestion
    license = with licenses; [ gpl3Only ];
```
