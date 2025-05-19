From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlyriceditor: init at 3.3
Date: Mon, 19 May 2025 09:00:07 +0000
Message-ID: <408147.rc2095218831@nixpkgs.nixlore.dev>
In-Reply-To: <408147.rc2094426379@nixpkgs.nixlore.dev>
References: <408147@nixpkgs.nixlore.dev> <408147.rc2094426379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408147#discussion_r2095218831
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    qt6.qtmultimedia
> +  ];
> +
> +  installPhase =
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications
> +        mv karlyriceditor.app $out/Applications

Unfortunately I don't have any means to test this out on a macOS. Since there is no guideline, I tried adding support for it looking at other package definitions, but now, knowing it doesn't work, I removed it.
