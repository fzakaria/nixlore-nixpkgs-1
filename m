From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 18 Apr 2024 04:21:58 +0000
Message-ID: <304943.rc1569927518@nixpkgs.nixlore.dev>
In-Reply-To: <304943.patch.6e5179b8bee2@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.patch.6e5179b8bee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1569927518
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  lib,
> +  python3,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "rimsort";
> +  version = "unstable-2024-04-15";

Probably should prefix the version with `0-`.
