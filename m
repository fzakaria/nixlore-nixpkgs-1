From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/your_spotify: init at 1.10.1
Date: Thu, 14 Mar 2024 19:16:21 +0000
Message-ID: <293817.rc1525378330@nixpkgs.nixlore.dev>
In-Reply-To: <293817.rc1514930008@nixpkgs.nixlore.dev>
References: <293817@nixpkgs.nixlore.dev> <293817.rc1514930008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293817#discussion_r1525378330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/client.nix b/pkgs/by-name/yo/your_spotify/client.nix
> @@ -0,0 +1,54 @@
> [...]
> +  prefetch-yarn-deps,
> +  src,
> +  version,
> +  yarn,
> +}:
> +mkYarnPackage rec {
> +  inherit version src;
> +  name = "your_spotify_client-${version}";

Then we can set name manually but we should definitely set pname+version
