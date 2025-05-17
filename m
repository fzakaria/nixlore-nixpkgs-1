From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libansilove: init at 1.4.2
Date: Sat, 17 May 2025 21:54:43 +0000
Message-ID: <408159.rc2094217850@nixpkgs.nixlore.dev>
In-Reply-To: <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
References: <408159@nixpkgs.nixlore.dev> <408159.patch.79927b4ec250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408159#discussion_r2094217850
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, gd
> +,
> +}:

Nixpkgs no longer uses this style of formatting - please reformat this file using `nixfmt-rfc-style`, which produces lists like this:
```nix
{
  lib,
  stdenv,
  // and so on
}
```
This is necessary for the CI to pass.
