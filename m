From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Tue, 12 Mar 2024 03:17:08 +0000
Message-ID: <286125.rc1520794820@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1497293533@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1497293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1520794820
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MkbdjUL9ZC/JVBCSCgNLqTObISczPhJtDKKOSa85gmA=";
> +    fetchSubmodules = true;

I wrote my comment before I saw yours, sorry. Your reasoning makes sense.
