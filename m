From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdns-reflector: init at unstable-2023-09-15
Date: Tue, 27 Feb 2024 03:15:17 +0000
Message-ID: <291303.rc1503580338@nixpkgs.nixlore.dev>
In-Reply-To: <291303.patch.9f8e4991887c@nixpkgs.nixlore.dev>
References: <291303@nixpkgs.nixlore.dev> <291303.patch.9f8e4991887c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291303#discussion_r1503580338
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdns-reflector/package.nix b/pkgs/by-name/md/mdns-reflector/package.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, unstableGitUpdater, cmake, lib }: stdenv.mkDerivation rec {
> +  pname = "mdns-reflector";
> +  version = "unstable-2023-09-15";

```suggestion
  version = "0.0.1-unstable-2023-09-15";
```

[package versions must start with a digit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
