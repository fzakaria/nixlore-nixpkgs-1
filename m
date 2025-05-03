From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 20:48:12 +0000
Message-ID: <403871.rc2072463909@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072411838@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072411838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072463909
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
> @@ -51,52 +60,47 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  enableParallelInstalling = false;

OK, thanks for clarifying. I hit some errors with c4group before adding ninja, so I'm pretty sure this works.
