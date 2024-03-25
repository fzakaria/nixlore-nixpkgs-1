From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Mon, 25 Mar 2024 04:24:59 +0000
Message-ID: <271342.rc1537040383@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1536914316@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1536914316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1537040383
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

However, I see I have used underscores in the nixos modules and `linux_kernels.nix`. Do you recommend changing those?
