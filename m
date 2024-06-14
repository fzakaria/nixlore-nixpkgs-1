From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imsprog: init at 1.4.1
Date: Fri, 14 Jun 2024 18:23:25 +0000
Message-ID: <312900.rc1640199349@nixpkgs.nixlore.dev>
In-Reply-To: <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
References: <312900@nixpkgs.nixlore.dev> <312900.patch.d5315ba2feab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312900#discussion_r1640199349
X-GitHub-Login: Aleksanaa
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

Please move this comment above `postPatch`
