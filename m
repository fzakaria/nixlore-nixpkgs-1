From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxengine: init at unstable-2025-04-14
Date: Mon, 04 Aug 2025 16:30:10 +0000
Message-ID: <425174.rc2251993935@nixpkgs.nixlore.dev>
In-Reply-To: <425174.rc2251985857@nixpkgs.nixlore.dev>
References: <425174@nixpkgs.nixlore.dev> <425174.rc2251985857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425174#discussion_r2251993935
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxengine/package.nix b/pkgs/by-name/fl/fluxengine/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    wxGTK32
> +    wrapGAppsHook3
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm555 {brother120tool,brother240tool,fluxengine,fluxengine-gui,upgrade-flux-file} $out/bin
> +  '';

Derp, I keep doing this! Are you doing this by eye or with nixpkgs-hammering?
