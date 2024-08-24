From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyopencl: 2024.2.6 -> 2024.2.7
Date: Sat, 24 Aug 2024 00:20:34 +0000
Message-ID: <336885.rc1729625703@nixpkgs.nixlore.dev>
In-Reply-To: <336885.patch.f990b5a9c134@nixpkgs.nixlore.dev>
References: <336885@nixpkgs.nixlore.dev> <336885.patch.f990b5a9c134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336885#discussion_r1729625703
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -12,43 +12,39 @@
> [...]
> -  nativeBuildInputs = [
> +  build-system = [
>      cmake
>      nanobind
>      ninja
>      numpy
> -    oldest-supported-numpy
>      pathspec

```suggestion
```

with https://github.com/NixOS/nixpkgs/pull/336897
