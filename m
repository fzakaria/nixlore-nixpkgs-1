From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sat, 26 Oct 2024 10:16:24 +0000
Message-ID: <351062.rc1817768413@nixpkgs.nixlore.dev>
In-Reply-To: <351062.r2397140609@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev> <351062.r2397140609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#discussion_r1817768413
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mem-encryption-tests/default.nix b/pkgs/os-specific/linux/mem-encryption-tests/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, linuxPackages, kernel ? linuxPackages.kernel }:
> +
> +stdenv.mkDerivation {
> +  pname = "mem-encryption-tests";
> +  version = "0-master-2022-12-07";

```suggestion
  version = "0-unstable-2022-12-07";
```
