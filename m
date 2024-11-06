From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootc: init at 1.1.0
Date: Wed, 06 Nov 2024 02:46:33 +0000
Message-ID: <352931.rc1830321313@nixpkgs.nixlore.dev>
In-Reply-To: <352931.patch.3f9c147fde16@nixpkgs.nixlore.dev>
References: <352931@nixpkgs.nixlore.dev> <352931.patch.3f9c147fde16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352931#discussion_r1830321313
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libz
> +    zstd
> +    openssl
> +    glib
> +    ostree
> +  ];
> +
> +  nativeInstallCheckInputs = [

You need `doInstallCheck = true;`. See manual above
