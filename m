From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stable-baselines3: 2.4.0 -> 2.4.1-unstable-2025-01-07
Date: Mon, 13 Jan 2025 09:31:21 +0000
Message-ID: <373253.rc1912896202@nixpkgs.nixlore.dev>
In-Reply-To: <373253.patch.617a55ad7994@nixpkgs.nixlore.dev>
References: <373253@nixpkgs.nixlore.dev> <373253.patch.617a55ad7994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373253#discussion_r1912896202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
> @@ -22,14 +22,16 @@
>  }:
>  buildPythonPackage rec {
>    pname = "stable-baselines3";
> -  version = "2.4.0";
> +  # TODO: To this date, the latest release is not compatible with numpy 2
> +  version = "2.4.1-unstable-2025-01-07";

Why then don't stay on 2.4.1?
