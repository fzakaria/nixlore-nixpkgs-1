From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Fri, 05 Jan 2024 16:41:17 +0000
Message-ID: <271342.rc1443105566@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1442523410@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1442523410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1443105566
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix b/pkgs/os-specific/linux/ryzen-monitor-ng/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ryzen_monitor_ng";

Your proposed change conflicts with this rule:

https://github.com/NixOS/nixpkgs/blob/535caea95c5957391e878fe43fdaf81e0946e869/pkgs/README.md?plain=1#L347

And the name of the upstream package uses `_`
