From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:50:15 +0000
Message-ID: <277661.rc1470123231@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1470103784@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1470103784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470123231
X-GitHub-Login: lukegb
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

In general I prefer builds from GitHub; that way it's more obvious that the source is what you're building. Pypi tarballs are provided by the uploader, so can be quite different from the source on GitHub...
