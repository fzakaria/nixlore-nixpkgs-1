From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Wed, 16 Oct 2024 06:49:52 +0000
Message-ID: <336191.rc1802461755@nixpkgs.nixlore.dev>
In-Reply-To: <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev> <336191.patch.e5c477ab5735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#discussion_r1802461755
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    psutil
> +    pyinstaller
> +    pyperclip
> +    requests
> +    rsa
> +    six
> +    wxpython
> +  ];

By convention these should be ordered differently. `src` first, then `buildInputs`, phases, and `desktopItem`(s) at the end. See e.g. [the furmark package](https://github.com/NixOS/nixpkgs/blob/10eedf98f67223c9a23f77907b08b80fd35cffeb/pkgs/by-name/fu/furmark/package.nix).
