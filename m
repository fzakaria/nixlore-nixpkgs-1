From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 14:30:48 +0000
Message-ID: <307683.rc1587740998@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1587718552@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1587718552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587740998
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, cmake
> +, libGLU
> +, fetchFromGitHub

No worries at all! Thanks for paying attention to all of the details. I'd rather have someone question all the tiny things instead of having no conversions here at all ❤️
