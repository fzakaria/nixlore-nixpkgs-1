From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chawan: init at 0-unstable-2024-03-01
Date: Fri, 01 Mar 2024 09:40:33 +0000
Message-ID: <292494.rc1508731938@nixpkgs.nixlore.dev>
In-Reply-To: <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
References: <292494@nixpkgs.nixlore.dev> <292494.patch.f15d9c9c1e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292494#discussion_r1508731938
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +, perl
> +, pkg-config
> +, zlib
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "chawan";
> +  version = "20240301";

it looks like chawan doesn't have any tags, so version should be  `0-unstable-2024-03-01`
