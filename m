From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kohighlights: init at 2.3.1.0
Date: Fri, 23 May 2025 13:13:00 +0000
Message-ID: <402909.rc2104562706@nixpkgs.nixlore.dev>
In-Reply-To: <402909.patch.d5e4bc3d068c@nixpkgs.nixlore.dev>
References: <402909@nixpkgs.nixlore.dev> <402909.patch.d5e4bc3d068c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402909#discussion_r2104562706
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/KoHighlights
> +    cp -r * $out/share/KoHighlights

Might remove docs and screens?
