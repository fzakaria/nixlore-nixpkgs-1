From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresplit: init at 0-unstable-2024-06-05
Date: Fri, 13 Sep 2024 07:28:20 +0000
Message-ID: <341396.rc1758331638@nixpkgs.nixlore.dev>
In-Reply-To: <341396.rc1757279938@nixpkgs.nixlore.dev>
References: <341396@nixpkgs.nixlore.dev> <341396.rc1757279938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341396#discussion_r1758331638
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    jansson
> +    luajit
> +  ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  passthru.updateScript = unstableGitUpdater {
> +    url = "https://github.com/wins1ey/LibreSplit.git";

Apparently just the url is redundant (I tried both update.nix and nix-update)
