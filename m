From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyphernetes: init at v0.17.0
Date: Tue, 31 Dec 2024 09:08:06 +0000
Message-ID: <369554.rc1900000253@nixpkgs.nixlore.dev>
In-Reply-To: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev> <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554#discussion_r1900000253
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      kshlm
> +      stefankeidel
> +    ];
> +    mainProgram = "cyphernetes";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Nit: passthru comes before meta per convention
