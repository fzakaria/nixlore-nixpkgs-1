From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Sat, 06 Apr 2024 09:55:02 +0000
Message-ID: <301010.rc1554559350@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1554559350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,59 @@
> +{ lib, buildDotnetModule, fetchFromGitHub, dotnetCorePackages, buildNpmPackage }:
> +let
> +
> +  version = "3.3.4";
> +  gsrc = fetchFromGitHub {

```suggestion
  src = fetchFromGitHub {
```
