From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ao3downloader: init at 2025.6.1
Date: Fri, 04 Jul 2025 06:22:45 +0000
Message-ID: <419739.rc2184514441@nixpkgs.nixlore.dev>
In-Reply-To: <419739.rc2184478380@nixpkgs.nixlore.dev>
References: <419739@nixpkgs.nixlore.dev> <419739.rc2184478380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419739#discussion_r2184514441
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/ao3downloader/package.nix b/pkgs/by-name/ao/ao3downloader/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python312Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python312Packages.buildPythonApplication rec {

[The project explicitly does not support Python 3.13 yet](https://github.com/nianeyna/ao3downloader/blob/f8399bb8aca276ae7359157b90afd13925c90056/pyproject.toml#L8), and I didn't know of a better way to express "latest python less than 3.13"
