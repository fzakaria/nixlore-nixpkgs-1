From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Mon, 29 Apr 2024 13:55:42 +0000
Message-ID: <298641.rc1583137474@nixpkgs.nixlore.dev>
In-Reply-To: <298641.patch.a3beb09a7044@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev> <298641.patch.a3beb09a7044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#discussion_r1583137474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -52,23 +54,24 @@ stdenv.mkDerivation rec {
> [...]
>      # and /var
> -    ./no-files-in-etc-and-var.patch
> +    # ./no-files-in-etc-and-var.patch
>  
>      # Avoid build-only inputs in closure leaked by configure command:
>      #   https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143344162
> -    ./skip-CONFIGURE_COMMAND.patch
> +    # ./skip-CONFIGURE_COMMAND.patch

If those patches are now unused, I would suggest to delete them
