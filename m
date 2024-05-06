From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client-bin: init at 3.13.0
Date: Mon, 06 May 2024 10:16:21 +0000
Message-ID: <308426.rc1590806463@nixpkgs.nixlore.dev>
In-Reply-To: <308426.rc1588971502@nixpkgs.nixlore.dev>
References: <308426@nixpkgs.nixlore.dev> <308426.rc1588971502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308426#discussion_r1590806463
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-client-bin/package.nix b/pkgs/by-name/ne/nextcloud-client-bin/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://nextcloud.com";
> +    description = "Desktop Client for Nextcloud";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [  ];

Yes, though it's not enforced treewide as of yet, only in some paths:
https://github.com/NixOS/nixpkgs/blob/75ae7621330ff8db944ce4dff4374e182d5d151f/.github/workflows/check-nix-format.yml#L35-L43
