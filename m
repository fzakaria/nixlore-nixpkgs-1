From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmware-horizon-client: 2406 -> 2503, rename to omnissa-horizon-client
Date: Fri, 04 Jul 2025 07:02:37 +0000
Message-ID: <401532.rc2184576990@nixpkgs.nixlore.dev>
In-Reply-To: <401532.rc2157473352@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev> <401532.rc2157473352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532#discussion_r2184576990
X-GitHub-Login: mhutter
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

Yes for the time being I'll have to work with this anyway.
