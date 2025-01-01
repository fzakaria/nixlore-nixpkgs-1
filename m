From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pimsync: init at 0.1.0
Date: Wed, 01 Jan 2025 16:11:28 +0000
Message-ID: <369933.rc1900425019@nixpkgs.nixlore.dev>
In-Reply-To: <369933.rc1900424544@nixpkgs.nixlore.dev>
References: <369933@nixpkgs.nixlore.dev> <369933.rc1900424544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369933#discussion_r1900425019
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pimsync/package.nix b/pkgs/by-name/pi/pimsync/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  python3,
> +  conda,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "miniforge";

wait i commited the wrong branch :sob:, thanks for addressing.
Let me fix this ASAP
