From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subtitlecomposer: init at 0.8.0
Date: Mon, 04 Mar 2024 08:59:24 +0000
Message-ID: <273272.rc1510803684@nixpkgs.nixlore.dev>
In-Reply-To: <273272.rc1510569646@nixpkgs.nixlore.dev>
References: <273272@nixpkgs.nixlore.dev> <273272.rc1510569646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273272#discussion_r1510803684
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitlecomposer/package.nix b/pkgs/by-name/su/subtitlecomposer/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, cmake
> +, extra-cmake-modules
> +, ffmpeg
> +, openal
> +, libsForQt5
> +}:
> +
> +libsForQt5.mkDerivation rec {

Done!
