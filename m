From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmware-horizon-client: 2406 -> 2503, rename to omnissa-horizon-client
Date: Thu, 19 Jun 2025 18:03:42 +0000
Message-ID: <401532.rc2157473352@nixpkgs.nixlore.dev>
In-Reply-To: <401532.patch.29761d49ba4a@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev> <401532.patch.29761d49ba4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532#discussion_r2157473352
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
> @@ -145,19 +145,19 @@ stdenv.mkDerivation {
> [...]
>      inherit mainProgram;
> -    description = "Allows you to connect to your VMware Horizon virtual desktop";
> -    homepage = "https://www.vmware.com/go/viewclients";
> +    description = "Allows you to connect to your Omnissa Horizon virtual desktop";
> +    homepage = "https://www.omnissa.com/products/horizon-8/";
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
>      maintainers = [ ];

Are you willing to be a maintainer?
