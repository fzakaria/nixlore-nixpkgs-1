From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_portaudio:_19.7.0_=E2=86=92_19.7.0-unstable-2?= =?utf-8?q?026-02-19;_portaudiocpp:_init?=
Date: Sun, 01 Mar 2026 20:27:00 +0000
Message-ID: <394989.rc2869763040@nixpkgs.nixlore.dev>
In-Reply-To: <394989.patch.0a35ad640c67@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev> <394989.patch.0a35ad640c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989#discussion_r2869763040
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portaudiocpp/package.nix b/pkgs/by-name/po/portaudiocpp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    portaudio

`portaudio` should be in `propagatedBuildInputs`.
