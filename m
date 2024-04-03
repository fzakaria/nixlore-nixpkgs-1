From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koji: init at 2.2.0
Date: Wed, 03 Apr 2024 02:25:44 +0000
Message-ID: <301090.rc1548832497@nixpkgs.nixlore.dev>
In-Reply-To: <301090.patch.f9f1092c7393@nixpkgs.nixlore.dev>
References: <301090@nixpkgs.nixlore.dev> <301090.patch.f9f1092c7393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301090#discussion_r1548832497
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koji/package.nix b/pkgs/by-name/ko/koji/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, perl
> +, udev
> +, openssl
> +, lib

`lib` should be on the first line.
