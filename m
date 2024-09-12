From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Thu, 12 Sep 2024 08:53:58 +0000
Message-ID: <336754.rc1756434804@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1756434804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -1,103 +1,50 @@
> [...]
> -    # Needed with GCC 12
> -    "-Wno-error=address"
> -    "-Wno-error=deprecated-declarations"
> -    "-Wno-error=use-after-free"
> -  ];
> -
>    installPhase = ''
> -    runHook preInstall

The runHooks should be kept
