From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 20:13:05 +0000
Message-ID: <374336.rc1919143752@nixpkgs.nixlore.dev>
In-Reply-To: <374336.rc1919112376@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.rc1919112376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r1919143752
X-GitHub-Login: ivankovnatsky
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

Sorry, old habit of nixpkgs-fmt. Replacing it now.
