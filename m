From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abb-libegm: init at 0-unstable-2023-02-22
Date: Wed, 04 Mar 2026 02:14:39 +0000
Message-ID: <417824.rc2881430739@nixpkgs.nixlore.dev>
In-Reply-To: <417824@nixpkgs.nixlore.dev>
References: <417824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417824#discussion_r2881430739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abb_libegm/package.nix b/pkgs/by-name/ab/abb_libegm/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  unstableGitUpdater,
> +  cmake,
> +  boost186,
> +  protobuf,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "abb_libegm";

```suggestion
  pname = "abb-libegm";
```
Please also rename the directory
