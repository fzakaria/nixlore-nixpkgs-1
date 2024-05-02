From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Thu, 02 May 2024 14:35:00 +0000
Message-ID: <307683.rc1587747727@nixpkgs.nixlore.dev>
In-Reply-To: <307683.rc1587718552@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.rc1587718552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1587747727
X-GitHub-Login: afh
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

That's great to hear, thank you for appreciating it 🙂
