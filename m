From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openclonk: fix build
Date: Sat, 03 May 2025 17:08:13 +0000
Message-ID: <403871.rc2072431027@nixpkgs.nixlore.dev>
In-Reply-To: <403871.rc2072411838@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev> <403871.rc2072411838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871#discussion_r2072431027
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

So I played a bit after rebuilding multiple times - no problems. It looks like the c4group part is working correctly, but I'll still wait for you feedback here.
