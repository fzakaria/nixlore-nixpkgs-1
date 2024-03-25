From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 04:15:09 +0000
Message-ID: <271342.rc1537036718@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1536914316@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1536914316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537036718
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryzen_monitor_ng/package.nix b/pkgs/by-name/ry/ryzen_monitor_ng/package.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ryzen_monitor_ng";

My understanding of `pname` is that it should match upstream:

https://github.com/NixOS/nixpkgs/blob/57e6b3a9e4ebec5aa121188301f04a6b8c354c9b/pkgs/README.md?plain=1#L349

For all file names and paths, dashes should be used:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#code-conventions


Upstream uses `ryzen_monitor_ng`, so I have set `pname=ryzen_monitor_ng` and used `ryzen-monitor-ng` for all file and path names, and for the entries in `all-packages.nix`.
