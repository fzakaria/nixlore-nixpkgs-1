From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgourou: 0.8.2 -> 0.8.7
Date: Fri, 30 May 2025 22:24:55 +0000
Message-ID: <411429.rc2116816684@nixpkgs.nixlore.dev>
In-Reply-To: <411429.rc2116814067@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev> <411429.rc2116814067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429#discussion_r2116816684
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgourou/package.nix b/pkgs/by-name/li/libgourou/package.nix
> @@ -12,12 +12,11 @@
> [...]
> -  version = "0.8.2";
> +  version = "0.8.7";
>  
>    src = fetchzip {
> -    url = "https://indefero.soutade.fr/p/libgourou/source/download/v${version}/";
> -    sha256 = "sha256-adkrvBCgN07Ir+J3JFCy+X9p9609lj1w8nElrlHXTxc";
> -    extension = "zip";
> +    url = "https://forge.soutade.fr/soutade/libgourou/archive/v${version}.tar.gz";

Also, you could try the more specific `fetchFromGitea` to get the source.
