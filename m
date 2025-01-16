From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 19:44:47 +0000
Message-ID: <374336.rc1919112376@nixpkgs.nixlore.dev>
In-Reply-To: <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.patch.38b07bd7158c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r1919112376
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

i have the feeling that this is not correctly formatted according nixfmt-rfc-style and am also unsure why ci is not crying about it.
