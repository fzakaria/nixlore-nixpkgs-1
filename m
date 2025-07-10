From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extract-dtb: init at 1.2.3
Date: Thu, 10 Jul 2025 09:34:06 +0000
Message-ID: <423755.rc2197134492@nixpkgs.nixlore.dev>
In-Reply-To: <423755.patch.69ddebb5c7cc@nixpkgs.nixlore.dev>
References: <423755@nixpkgs.nixlore.dev> <423755.patch.69ddebb5c7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423755#discussion_r2197134492
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-dtb/package.nix b/pkgs/by-name/ex/extract-dtb/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "Extract device tree blobs (dtb) from kernel images";
> +    homepage = "https://github.com/PabloCastellano/extract-dtb";
> +    changelog = "https://github.com/PabloCastellano/extract-dtb/releases/tag/${version}";
> +    license = lib.licenses.gpl3;

ideally this should specify is its gpl3Plus or gpl3Only.
