From: "matteo4375" <matteo4375@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add gapps hook to fix crashing when opening file picker
Date: Mon, 08 Jul 2024 14:16:23 +0000
Message-ID: <324909.rc1668725322@nixpkgs.nixlore.dev>
In-Reply-To: <324909.rc1667370827@nixpkgs.nixlore.dev>
References: <324909@nixpkgs.nixlore.dev> <324909.rc1667370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324909#discussion_r1668725322
X-GitHub-Login: matteo4375
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -81,7 +82,7 @@ stdenv.mkDerivation {
>      (lib.cmakeBool "USE_FAUDIO" faudioSupport)
>    ];
>  
> -  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook wrapGAppsHook3 ];

Thanks. I have done that now.
