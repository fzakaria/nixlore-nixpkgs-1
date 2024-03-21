From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sold: init at 0-unstable-2024-02-22
Date: Thu, 21 Mar 2024 21:01:02 +0000
Message-ID: <297741.rc1534676830@nixpkgs.nixlore.dev>
In-Reply-To: <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
References: <297741@nixpkgs.nixlore.dev> <297741.patch.3dc429a5f92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297741#discussion_r1534676830
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sold/package.nix b/pkgs/by-name/so/sold/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  cmake,
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sold";
> +  version = "0-unstable-2024-02-22";

1.11.0?
