From: "bakerboy448" <bakerboy448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 25 Feb 2025 17:00:52 +0000
Message-ID: <384974.rc1970193968@nixpkgs.nixlore.dev>
In-Reply-To: <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev> <384974.patch.01b810021c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#discussion_r1970193968
X-GitHub-Login: bakerboy448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radarr/package.nix b/pkgs/by-name/ra/radarr/package.nix
> @@ -0,0 +1,203 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  buildDotnetModule,
> +  dotnetCorePackages,
> +  sqlite,
> +  withFFmpeg ? true, # replace bundled ffprobe binary with symlink to ffmpeg package.

replacing the bundled ffprobe binary is not support and breaks radarr functionality.  the same applies for sonarr

custom binaries are purpose shipped.
