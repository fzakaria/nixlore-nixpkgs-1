From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Sat, 20 Apr 2024 15:37:29 +0000
Message-ID: <286873.rc1573320333@nixpkgs.nixlore.dev>
In-Reply-To: <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1573320333
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DSYSTEM_LMDBAL=False"
> +  ];
> +
> +  meta = with lib; {
> +    description = "squawk";

Does not describe what this application is for, please correct this
