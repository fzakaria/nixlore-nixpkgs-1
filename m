From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] see-cat: init at 0.8.1
Date: Tue, 10 Sep 2024 07:33:47 +0000
Message-ID: <340941.rc1751419053@nixpkgs.nixlore.dev>
In-Reply-To: <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
References: <340941@nixpkgs.nixlore.dev> <340941.patch.a1ba031cd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340941#discussion_r1751419053
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +  perl,

Also
