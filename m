From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insync-nautilus: init at 3.8.7.50516
Date: Tue, 09 Apr 2024 09:27:23 +0000
Message-ID: <302422.rc1557308722@nixpkgs.nixlore.dev>
In-Reply-To: <302422.rc1557276869@nixpkgs.nixlore.dev>
References: <302422@nixpkgs.nixlore.dev> <302422.rc1557276869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302422#discussion_r1557308722
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/insync-nautilus/package.nix b/pkgs/by-name/in/insync-nautilus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    homepage = "https://www.insynchq.com";
> +    description = "Sync all your Google Drive & OneDrive accounts to your local filesystem";
> +    longDescription = ''
> +      Insync integrates with your file manager so you can use your Google Drive or OneDrive files
> +      locally while getting the benefits of the cloud. Sync any local folder, sync multiple accounts and sync across
> +      Linux, Windows and Mac. Refine your setup with docs conversion, ignore rules, symlink support and much more.
> +      This package contains the Python extension and icons for integrating Insync with Nautilus.
> +    '';

I will simplify
