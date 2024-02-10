From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hifiscan: init at 1.5.2
Date: Sat, 10 Feb 2024 00:54:50 +0000
Message-ID: <285560.rc1484917327@nixpkgs.nixlore.dev>
In-Reply-To: <285560.rc1475028489@nixpkgs.nixlore.dev>
References: <285560@nixpkgs.nixlore.dev> <285560.rc1475028489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285560#discussion_r1484917327
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hifiscan/package.nix b/pkgs/by-name/hi/hifiscan/package.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, python3Packages
> +, fetchPypi
> +}:
> +let
> +  inherit (python3Packages) numpy sounddevice pyqt6 pyqt6-sip pyqtgraph;
> +
> +  eventkit = let

Yeah, I did some more research, and turned out that eventkit might actually get used by someone else. So I guess I'll just move everything to pythonPackages in the end
