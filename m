From: "andreivolt" <andreivolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spotify-cli: init at 0.3.12
Date: Wed, 31 Jan 2024 19:26:08 +0000
Message-ID: <284327.rc1473361010@nixpkgs.nixlore.dev>
In-Reply-To: <284327.rc1468919267@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev> <284327.rc1468919267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327#discussion_r1473361010
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotify-cli/package.nix b/pkgs/by-name/sp/spotify-cli/package.nix
> @@ -0,0 +1,33 @@
> +{ lib, python3Packages, fetchFromGitHub, buildPythonApplication }:
> +
> +buildPythonApplication rec {

Yep! just did now
