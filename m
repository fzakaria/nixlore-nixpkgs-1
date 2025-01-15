From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] include-what-you-use: 0.22 -> 0.23
Date: Wed, 15 Jan 2025 23:56:39 +0000
Message-ID: <369857.rc1917487186@nixpkgs.nixlore.dev>
In-Reply-To: <369857.patch.1fef95235334@nixpkgs.nixlore.dev>
References: <369857@nixpkgs.nixlore.dev> <369857.patch.1fef95235334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369857#discussion_r1917487186
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/include-what-you-use/default.nix b/pkgs/development/tools/analysis/include-what-you-use/default.nix
> @@ -1,20 +1,23 @@
> [...]
> -    url = "${meta.homepage}/downloads/${pname}-${version}.src.tar.gz";
> -    hash = "sha256-hZB0tGHqS4MlpzQYwgfKM7XmVmsI5rWH65FkQWVppt0=";
> +  src = fetchFromGitHub {
> +    owner = "include-what-you-use";
> +    repo = "include-what-you-use";
> +    tag = version;
> +    hash = "sha256-djL1nfyVvkB+qnms8t2kVEZfJVvYWzLA1lpmznJCPsU=";
>    };

Arguably we might want to keep using the upstream-provided source tarballs.
