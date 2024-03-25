From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: init at 22+36
Date: Mon, 25 Mar 2024 13:43:49 +0000
Message-ID: <295440.rc1537622307@nixpkgs.nixlore.dev>
In-Reply-To: <295440.rc1537605212@nixpkgs.nixlore.dev>
References: <295440@nixpkgs.nixlore.dev> <295440.rc1537605212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295440#discussion_r1537622307
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17287,6 +17292,7 @@ with pkgs;
>    zulu11 = callPackage ../development/compilers/zulu/11.nix { };
>    zulu17 = callPackage ../development/compilers/zulu/17.nix { };
>    zulu21 = callPackage ../development/compilers/zulu/21.nix { };
> +  zulu22 = callPackage ../development/compilers/zulu/22.nix { };

> only LTS versions of Zulu had Linux support in Nixpkgs and were exposed at the top level.

Thanks, I didn't know that, I'm removing `zulu22` from top level
