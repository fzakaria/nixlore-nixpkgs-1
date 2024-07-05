From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weevely: init at 4.0.2-unstable-2024-04-29
Date: Fri, 05 Jul 2024 18:56:21 +0000
Message-ID: <287904.rc1667063784@nixpkgs.nixlore.dev>
In-Reply-To: <287904.rc1665175558@nixpkgs.nixlore.dev>
References: <287904@nixpkgs.nixlore.dev> <287904.rc1665175558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287904#discussion_r1667063784
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weevely/package.nix b/pkgs/by-name/we/weevely/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, python3Packages
> +, makeWrapper
> +, installShellFiles
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "weevely";
> +  version = "4.0.1-unstable-2023-06-18";

In my opinion you should ask epinna to create a new release then. Where should this end? Creating a new package update pull request every single time he commits anything to this project?
