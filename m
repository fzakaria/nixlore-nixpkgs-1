From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Wed, 16 Oct 2024 07:02:32 +0000
Message-ID: <336191.rc1802476210@nixpkgs.nixlore.dev>
In-Reply-To: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1802476210
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    wxpython
> +  ];
> +
> +  meta = {
> +    description = "Pixel™ phone flashing GUI utility with features";
> +    homepage = "https://github.com/badabing2005/PixelFlasher";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.cjshearer ];

Package could have multiple maintainers in the future, this also makes the list more readable.
```suggestion
    maintainers = with lib.maintainers; [ cjshearer ];
```
