From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-overfocus: init at 0.2.3-fix
Date: Thu, 16 Nov 2023 15:41:18 +0000
Message-ID: <267765.rc1395927050@nixpkgs.nixlore.dev>
In-Reply-To: <267765.patch.3598eed0f5c3@nixpkgs.nixlore.dev>
References: <267765@nixpkgs.nixlore.dev> <267765.patch.3598eed0f5c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267765#discussion_r1395927050
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sway-overfocus/package.nix b/pkgs/by-name/sw/sway-overfocus/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  rustPlatform,
> +  ...

Please do not use elipsis on packages. Pull what is needed.
