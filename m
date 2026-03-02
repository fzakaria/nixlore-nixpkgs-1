From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_portaudio:_19.7.0_=E2=86=92_19.7.0-unstable-2?= =?utf-8?q?026-02-19;_portaudiocpp:_init?=
Date: Mon, 02 Mar 2026 08:06:04 +0000
Message-ID: <394989.rc2871049670@nixpkgs.nixlore.dev>
In-Reply-To: <394989.rc2869763040@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev> <394989.rc2869763040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989#discussion_r2871049670
X-GitHub-Login: illdefined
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

I amended the relevant commit.
