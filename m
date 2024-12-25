From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] goverlay: 0.7.1 -> 1.2
Date: Wed, 25 Dec 2024 21:33:52 +0000
Message-ID: <368202.rc1897481913@nixpkgs.nixlore.dev>
In-Reply-To: <368202.patch.9f6bddf441b3@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev> <368202.patch.9f6bddf441b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202#discussion_r1897481913
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
> @@ -1,91 +1,73 @@
> [...]
> +  stdenv,
>    systemd,
>    util-linux,
>    vulkan-tools,
>    which,
> -  nix-update-script,
> +  wrapQtAppsHook,
>  }:

For consistency with other packages, please put `lib` as the first attribute in the function call, followed by `stdenv` and `fetchFromGitHub`.
