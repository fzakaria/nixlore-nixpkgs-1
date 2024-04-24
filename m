From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-language-server: init at 1.0.8
Date: Wed, 24 Apr 2024 04:29:18 +0000
Message-ID: <301730.rc1577236528@nixpkgs.nixlore.dev>
In-Reply-To: <301730.rc1555517736@nixpkgs.nixlore.dev>
References: <301730@nixpkgs.nixlore.dev> <301730.rc1555517736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301730#discussion_r1577236528
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-language-server/package.nix b/pkgs/by-name/sp/spectral-language-server/package.nix
> @@ -0,0 +1,93 @@
> +{ lib
> +, buildNpmPackage
> +, fetchFromGitHub
> +, typescript
> +, jq
> +}:
> +let
> +  # Instead of the build script that spectral-language-server provides (ref: https://github.com/luizcorreia/spectral-language-server/blob/master/script/vscode-spectral-build.sh), we build vscode-spectral manually.

I added this reason in https://github.com/NixOS/nixpkgs/pull/301730/commits/678d4f8f32d1d7fbf3aef052094b0c9e3dc5cdf9.
