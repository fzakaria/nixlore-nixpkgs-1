From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.stable-baselines3: 2.4.0 -> 2.4.1-unstable-2025-01-07
Date: Mon, 13 Jan 2025 11:43:43 +0000
Message-ID: <373253.rc1913062128@nixpkgs.nixlore.dev>
In-Reply-To: <373253.rc1912896202@nixpkgs.nixlore.dev>
References: <373253@nixpkgs.nixlore.dev> <373253.rc1912896202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373253#discussion_r1913062128
X-GitHub-Login: GaetanLepage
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

No, that's the point. 2.4.1 doesn't ship numpy 2 compatibility.
I rephrased the comment. It's clearer now hopefully.
