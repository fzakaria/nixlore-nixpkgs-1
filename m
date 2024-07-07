From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 0-unstable-2024-03-28 -> 0-unstable-2024-06-23
Date: Sun, 07 Jul 2024 14:45:31 +0000
Message-ID: <324700.rc1667708797@nixpkgs.nixlore.dev>
In-Reply-To: <324700.patch.f7f3327ee3f1@nixpkgs.nixlore.dev>
References: <324700@nixpkgs.nixlore.dev> <324700.patch.f7f3327ee3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324700#discussion_r1667708797
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -96,7 +96,9 @@ stdenv.mkDerivation {
>      "libfive.stdlib"
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    tagFormat = "";
> +  };

can you explain why you made this change? Is the default something else than `""`?
