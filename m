From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Wed, 05 Feb 2025 03:32:25 +0000
Message-ID: <375229.rc1942198727@nixpkgs.nixlore.dev>
In-Reply-To: <375229.rc1941819837@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.rc1941819837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1942198727
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Lawstorant/boxflat";
> +    description = "Boxflat for Moza Racing. Control your Moza gear settings!";

I've updated the description, I believe it should fit now.
