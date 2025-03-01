From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 10.10.0 -> 11.0.0
Date: Sat, 01 Mar 2025 03:22:57 +0000
Message-ID: <375888.rc1976254251@nixpkgs.nixlore.dev>
In-Reply-To: <375888.patch.1cce2a1a306c@nixpkgs.nixlore.dev>
References: <375888@nixpkgs.nixlore.dev> <375888.patch.1cce2a1a306c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375888#discussion_r1976254251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -114,13 +114,13 @@ stdenv.mkDerivation rec {
> [...]
>    # <nixpkgs/pkgs/development/python-modules/libvirt/default.nix>
>    # SysVirt in <nixpkgs/pkgs/top-level/perl-packages.nix>
> -  version = "10.10.0";
> +  version = "11.0.0";
> 
>    src = fetchFromGitLab {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "libvirt";
    repo = "libvirt";
```
