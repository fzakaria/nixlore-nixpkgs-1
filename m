From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ed: a huge refactor
Date: Mon, 01 Jul 2024 06:08:42 +0000
Message-ID: <323718.rc1660514259@nixpkgs.nixlore.dev>
In-Reply-To: <323718.patch.79866be38381@nixpkgs.nixlore.dev>
References: <323718@nixpkgs.nixlore.dev> <323718.patch.79866be38381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323718#discussion_r1660514259
X-GitHub-Login: jtojnar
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

`edUnstable` should go to aliases as `throw`.
