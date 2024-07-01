From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed: a huge refactor
Date: Mon, 01 Jul 2024 12:16:53 +0000
Message-ID: <323718.rc1660961516@nixpkgs.nixlore.dev>
In-Reply-To: <323718.rc1660514259@nixpkgs.nixlore.dev>
References: <323718@nixpkgs.nixlore.dev> <323718.rc1660514259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323718#discussion_r1660961516
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30252,9 +30252,6 @@ with pkgs;
>  
>    ecs-agent = callPackage ../applications/virtualization/ecs-agent { };
>  
> -  inherit (recurseIntoAttrs (callPackage ../applications/editors/ed { }))
> -    ed edUnstable;

Done.
