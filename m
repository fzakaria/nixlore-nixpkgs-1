From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerrit-queue: init at 0.0.1
Date: Mon, 06 Nov 2023 20:25:14 +0000
Message-ID: <265922.rc1383941579@nixpkgs.nixlore.dev>
In-Reply-To: <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
References: <265922@nixpkgs.nixlore.dev> <265922.patch.c6e3fa39f28d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265922#discussion_r1383941579
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerrit-queue/package.nix b/pkgs/by-name/ge/gerrit-queue/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "flokli";
> +    repo = "gerrit-queue";
> +    rev = "0186dbde15c9b11dc17b422feb74c842f6fa605a";
> +    hash = "sha256-zXB5vre/Vr7UOyeMnf2RCtMKm+v5RENH7kGPr/2o7mI=";
> +  };
> +  vendorHash = "sha256-+Ig4D46NphzpWKXO23Haea9EqVtpda8v9zLPJkbe3bQ=";
> +
> +  meta = with lib; {

You're missing the meta.maintainers tag. Who should maintain this package? (:
