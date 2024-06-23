From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Sun, 23 Jun 2024 10:09:05 +0000
Message-ID: <312900.rc1650036315@nixpkgs.nixlore.dev>
In-Reply-To: <312900.rc1640199349@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.rc1640199349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1650036315
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    bash # for patching the shebang in bin/IMSProg_database_update
> +    libusb1
> +    qt5.qtbase
> +    qt5.qtwayland
> +  ];
> +
> +  postPatch = ''
> +    # change default hardcoded path for chip database file, udev rules et al

Done :smile:
