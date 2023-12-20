From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:32:29 +0000
Message-ID: <274862.rc1433000042@nixpkgs.nixlore.dev>
In-Reply-To: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1433000042
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psychtoolbox/default.nix b/pkgs/development/python-modules/psychtoolbox/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, ffmpeg-full
> +, gamemode
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "psychtoolbox";
> +  version = "3.0.19.0";
> +  src = fetchPypi {

Please order attributes as follows: pname, version, format/pyproject, disabled, src, <stuff ordered by phases>, meta.
