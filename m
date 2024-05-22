From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: init
Date: Wed, 22 May 2024 19:35:56 +0000
Message-ID: <313745.rc1610547763@nixpkgs.nixlore.dev>
In-Reply-To: <313745.rc1610539238@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev> <313745.rc1610539238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745#discussion_r1610547763
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, enablePng ? true
> +, enableUsb ? true
> +, enablePam ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pappl2";
> +  version = "unstable-2024-05-22";

Where is the precedent for this? Every package in nixpkgs I can find that doesn't have a stable version uses `unstable-<date>` as the version.
