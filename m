From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Sat, 17 Feb 2024 23:01:25 +0000
Message-ID: <289114.rc1493460141@nixpkgs.nixlore.dev>
In-Reply-To: <289114.rc1493450132@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.rc1493450132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1493460141
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, lib
> +, fetchFromGitHub
> +, boost
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "construct";
> +  version = "0-unstable-2024-01-16";

the only issue is that unstableGitupdater can't deal with those yet, so for derivations that use unstableGitupdater I leave old format

see
https://github.com/NixOS/nixpkgs/pull/280501
