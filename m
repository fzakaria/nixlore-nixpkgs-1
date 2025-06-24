From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pop-wallpapers:_1.0.5_=E2=86=92_1.0.5-unstable-?= =?utf-8?q?2025-06-24?=
Date: Tue, 24 Jun 2025 18:11:56 +0000
Message-ID: <419142.rc2164617298@nixpkgs.nixlore.dev>
In-Reply-To: <419142.rc2164585935@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev> <419142.rc2164585935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142#discussion_r2164617298
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
> @@ -3,25 +3,32 @@
> [...]
>    nativeBuildInputs = [ imagemagick ];
>  
>    makeFlags = [ "prefix=$(out)" ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  enableParallelBuilding = true;
> +
> +  passthru.updateScript = unstableGitUpdater { };

Applied.
