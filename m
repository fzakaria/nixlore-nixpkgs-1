From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi-esc: init 0.9.0
Date: Fri, 31 May 2024 19:02:07 +0000
Message-ID: <316044.rc1622847857@nixpkgs.nixlore.dev>
In-Reply-To: <316044.rc1622419524@nixpkgs.nixlore.dev>
References: <316044@nixpkgs.nixlore.dev> <316044.rc1622419524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316044#discussion_r1622847857
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi-esc/package.nix b/pkgs/by-name/pu/pulumi-esc/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  subPackages = "cmd/esc";
> +
> +  vendorHash = "sha256-Wcll/UWgCTBd1Bkbdt6kZZ6jgouWkzkFicv3CvX5hw4=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/pulumi/esc/cmd/esc/cli/version.Version=${src.rev}"

Yes, just comes out as "v0.9.0". Would you recommend doing it differently?
