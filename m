From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 20:25:16 +0000
Message-ID: <374336.rc1919155527@nixpkgs.nixlore.dev>
In-Reply-To: <374336.rc1919112376@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.rc1919112376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r1919155527
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
> @@ -1,7 +1,7 @@
> -{
> -  lib,
> -  buildGoModule,
> -  fetchFromGitHub,
> +{ lib
> +, buildGoModule

still does not look `nixfmt-rfc-style` formatted. Now also the pipeline has catched that.
I was not saying that it should not be formatted, but the devShell should contain the right formatter (which is [nixfmt-rfc-style](https://github.com/NixOS/nixpkgs/blob/3817f78894729cf7d07930a1b1c733b72f5b24a3/shell.nix#L34))
