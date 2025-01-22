From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: init at 0.5.8
Date: Wed, 22 Jan 2025 17:29:19 +0000
Message-ID: <374883.rc1925707210@nixpkgs.nixlore.dev>
In-Reply-To: <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
References: <374883@nixpkgs.nixlore.dev> <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374883#discussion_r1925707210
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    glib
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

`passthru`  should go at the end, right above `meta`.
