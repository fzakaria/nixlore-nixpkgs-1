From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:47:36 +0000
Message-ID: <277661.rc1470120060@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1470103784@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1470103784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470120060
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "handheld-daemon";
> +  version = "1.1.0";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "hhd-dev";
> +    repo = "hhd";
> +    rev = "abe34c6841476f5b41afe30ee18ff3e510402d68";

I don't know if it is helpful context, but hhd is versioned and also provided as a source tar ball from pypi.

https://pypi.org/project/hhd/

This nix pr builds from GitHub, but copr and aur both build from pypi.

So it may be better without the v
