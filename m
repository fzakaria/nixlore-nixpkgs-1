From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antonio-font: init at unstable-2013-11-21
Date: Sat, 14 Jun 2025 06:29:37 +0000
Message-ID: <416598.rc2146535597@nixpkgs.nixlore.dev>
In-Reply-To: <416598.patch.875d01752204@nixpkgs.nixlore.dev>
References: <416598@nixpkgs.nixlore.dev> <416598.patch.875d01752204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416598#discussion_r2146535597
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antonio-font/package.nix b/pkgs/by-name/an/antonio-font/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "antonio";
> +  version = "unstable-2013-11-21";

```suggestion
  version = "0-unstable-2013-11-21";
```
