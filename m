From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-zhooks: init at 0-unstable-10-31-2021
Date: Mon, 03 Jun 2024 00:19:31 +0000
Message-ID: <296562.rc1623681765@nixpkgs.nixlore.dev>
In-Reply-To: <296562.rc1623604099@nixpkgs.nixlore.dev>
References: <296562@nixpkgs.nixlore.dev> <296562.rc1623604099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296562#discussion_r1623681765
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-zhooks/package.nix b/pkgs/by-name/zs/zsh-zhooks/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +}: let
> +  pname = "zhooks";
> +  install_path = "share/zsh/${pname}";
> +in
> +  stdenv.mkDerivation {
> +    pname = "zsh-${pname}";

good catch thanks, fixed
