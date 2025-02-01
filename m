From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud-client: 5.3.1 -> 5.3.2
Date: Sat, 01 Feb 2025 22:22:03 +0000
Message-ID: <378553.rc1938356319@nixpkgs.nixlore.dev>
In-Reply-To: <378553.rc1938337984@nixpkgs.nixlore.dev>
References: <378553@nixpkgs.nixlore.dev> <378553.rc1938337984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378553#discussion_r1938356319
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client/package.nix b/pkgs/by-name/ow/owncloud-client/package.nix
> @@ -2,29 +2,33 @@
> [...]
> +  qt6Packages,
> +  # nativeBuildInputs
>    pkg-config,
>    cmake,
>    extra-cmake-modules,
> -  qt6,
> -  qt6Packages,
> +  # buildInputs

hmm, I'd keep them. I had another reviewer to explicitly ask me to keep these tidy and segmented. To whatever the convention, or lack of, I'd rather stick to it now. :)
