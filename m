From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Tue, 02 Apr 2024 14:53:24 +0000
Message-ID: <300343.rc1548051617@nixpkgs.nixlore.dev>
In-Reply-To: <300343.rc1545728488@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev> <300343.rc1545728488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#discussion_r1548051617
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
> @@ -1,22 +1,24 @@
> [...]
>  , nixosTests
>  , ...
>  }:
> -
>  beamPackages.mixRelease rec {
> -  pname = "pleroma";
> -  version = "3.11.0";
> +  pname = "akkoma";

It was required in the past due to a limitation of `mixRelease`. Cf. <https://github.com/NixOS/nixpkgs/pull/291553#issuecomment-1978271548> and <https://github.com/NixOS/nixpkgs/pull/192285#pullrequestreview-1116888215>.
