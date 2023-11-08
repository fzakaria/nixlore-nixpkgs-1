From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fna3d: init at 24.11
Date: Wed, 08 Nov 2023 07:56:40 +0000
Message-ID: <266200.rc1386148597@nixpkgs.nixlore.dev>
In-Reply-To: <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
References: <266200@nixpkgs.nixlore.dev> <266200.patch.412bca2b38a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266200#discussion_r1386148597
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Accuracy-focused XNA4 reimplementation for open platforms";
> +    homepage = "https://fna-xna.github.io/";
> +    license = licenses.mspl;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mrtnvgr ];

mainProgram is missing from the meta. Please add it, as the old behaviour is deprecated.
