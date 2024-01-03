From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 03 Jan 2024 15:11:29 +0000
Message-ID: <271342.rc1440565186@nixpkgs.nixlore.dev>
In-Reply-To: <271342.rc1430857737@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.rc1430857737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1440565186
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchFromGitLab, kernel, linuxHeaders }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ryzen_smu-${kernel.version}";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "mann1x";

> It is looking like we will need to maintain a repo with all the patches. PRs are not getting merged upstream quickly. Are you willing to set up the repo? I will change the `src` if you do.

https://github.com/Cryolitia/ryzen_smu
