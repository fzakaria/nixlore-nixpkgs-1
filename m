From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiff,libilbm: init at 0-unstable-2024-03-02
Date: Wed, 01 May 2024 15:43:13 +0000
Message-ID: <308273.rc1586438755@nixpkgs.nixlore.dev>
In-Reply-To: <308273.rc1586384595@nixpkgs.nixlore.dev>
References: <308273@nixpkgs.nixlore.dev> <308273.rc1586384595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308273#discussion_r1586438755
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiff/package.nix b/pkgs/by-name/li/libiff/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +, lib
> +, autoreconfHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "libiff";
> +  version = "0.1-unstable-2024-03-02";

Okay. I was going by the the contents of [the version file](https://github.com/svanderburg/libiff/blob/master/version), but you're right, it's probably not a formal version.
