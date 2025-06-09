From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psfeditor: init at 0-unstable-2025-04-07
Date: Mon, 09 Jun 2025 15:07:19 +0000
Message-ID: <396886.rc2135904484@nixpkgs.nixlore.dev>
In-Reply-To: <396886.patch.b3be5ac79d4e@nixpkgs.nixlore.dev>
References: <396886@nixpkgs.nixlore.dev> <396886.patch.b3be5ac79d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396886#discussion_r2135904484
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psfeditor/package.nix b/pkgs/by-name/ps/psfeditor/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/bin
> +    install ./PSFEditor $out/bin/

I would postpone until upstream adds an icon file, and a desktop file, if possible. I don't think its current situation is feature complete.
