From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.1.4 -> 2.1.5
Date: Mon, 15 Jan 2024 09:21:45 +0000
Message-ID: <280713.rc1452111184@nixpkgs.nixlore.dev>
In-Reply-To: <280713.rc1452010050@nixpkgs.nixlore.dev>
References: <280713@nixpkgs.nixlore.dev> <280713.rc1452010050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280713#discussion_r1452111184
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -1,58 +1,47 @@
> [...]
> -    pyqt5-stubs
> +    pyside6
>      qt-material
>    ];
>  
> -  preFixup = ''
> -    wrapQtApp "$out/bin/nitrokeyapp" \
> -      --set-default CRYPTOGRAPHY_OPENSSL_NO_LEGACY 1

Interesting, I do not get the warning and consequently removed the wrapping.
