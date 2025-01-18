From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-nuke: 2.25.0 -> 3.44.0
Date: Sat, 18 Jan 2025 14:59:46 +0000
Message-ID: <374286.rc1921086833@nixpkgs.nixlore.dev>
In-Reply-To: <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
References: <374286@nixpkgs.nixlore.dev> <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374286#discussion_r1921086833
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-nuke/package.nix b/pkgs/by-name/aw/aws-nuke/package.nix
> @@ -33,6 +33,7 @@ buildGoModule rec {
>    ldflags = [
>      "-s"
>      "-w"
> +    "-extldflags=\"-static\""
>    ];
>  
>    postInstall = ''

Whilst we are here, we could address #308283 for this package.
