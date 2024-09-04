From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update k3s packages and init v1.31.0
Date: Wed, 04 Sep 2024 09:58:33 +0000
Message-ID: <339264.rc1743433524@nixpkgs.nixlore.dev>
In-Reply-To: <339264.rc1742429186@nixpkgs.nixlore.dev>
References: <339264@nixpkgs.nixlore.dev> <339264.rc1742429186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339264#discussion_r1743433524
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31088,11 +31088,12 @@ with pkgs;
> [...]
> -  inherit (callPackage ../applications/networking/cluster/k3s { }) k3s_1_30;
> +  inherit (callPackage ../applications/networking/cluster/k3s { })
> +    k3s_1_28
> +    k3s_1_29
> +    k3s_1_30
> +    k3s_1_31
> +    ;
>    k3s = k3s_1_30;

I guess we'll have to change this in the backport pr.
