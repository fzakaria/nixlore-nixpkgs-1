From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 16 Jul 2024 08:44:38 +0000
Message-ID: <279789.rc1679001631@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1678815393@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1678815393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1679001631
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edido/package.nix b/pkgs/by-name/ed/edido/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +, diffutils
> +, findutils
> +, coreutils
> +, firmwarePaths ? [
> +    "/run/current-system/firmware"
> +  ]
> +}:
> +writeShellApplication {

I think it's fine if it's just for testing.
