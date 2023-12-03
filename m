From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.2.3 -> 1.3.0
Date: Sun, 03 Dec 2023 20:53:36 +0000
Message-ID: <268583.rc1413205740@nixpkgs.nixlore.dev>
In-Reply-To: <268583.patch.8f001560cf09@nixpkgs.nixlore.dev>
References: <268583@nixpkgs.nixlore.dev> <268583.patch.8f001560cf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268583#discussion_r1413205740
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -66,15 +66,8 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -      url = "https://github.com/mesonbuild/meson/commit/d5252c5d4cf1c1931fef0c1c98dd66c000891d21.patch";
> -      hash = "sha256-GiUNVul1N5Fl8mfqM7vA/r1FdKqImiDYLXMVDt77gvw=";
> -      excludes = [
> -        "docs/yaml/objects/dep.yaml"
> -      ];
> -    })
> +    # https://github.com/mesonbuild/meson/pull/12587
> +    ./007-darwin-case-sensitivity.patch

The patch is not in the commit.
