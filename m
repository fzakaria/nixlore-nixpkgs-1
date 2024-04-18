From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swww: 0.9.1 -> 0.9.4
Date: Thu, 18 Apr 2024 04:29:05 +0000
Message-ID: <304842.rc1569935047@nixpkgs.nixlore.dev>
In-Reply-To: <304842.patch.f5fa30df6564@nixpkgs.nixlore.dev>
References: <304842@nixpkgs.nixlore.dev> <304842.patch.f5fa30df6564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304842#discussion_r1569935047
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
> @@ -1,25 +1,29 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  lz4,
> +  libxkbcommon,
> +  installShellFiles,
> +  scdoc,

Why change this?
