From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libresplit: init at 0-unstable-2024-06-05
Date: Thu, 12 Sep 2024 17:23:18 +0000
Message-ID: <341396.rc1757285345@nixpkgs.nixlore.dev>
In-Reply-To: <341396.rc1757279938@nixpkgs.nixlore.dev>
References: <341396@nixpkgs.nixlore.dev> <341396.rc1757279938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341396#discussion_r1757285345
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

https://github.com/NixOS/nixpkgs/blob/b6050e73492a4d129b5fd3cb757804a918a9665e/pkgs/common-updater/unstable-updater.nix#L84

Nice!

Should I just remove the url or is the whole updater redundant?
