From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Tue, 04 Feb 2025 20:05:43 +0000
Message-ID: <375229.rc1941819837@nixpkgs.nixlore.dev>
In-Reply-To: <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1941819837
X-GitHub-Login: Tert0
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

Please change the description to fit https://nixos.org/manual/nixpkgs/stable/#var-meta-description
