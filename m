From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Tue, 02 Jul 2024 13:57:23 +0000
Message-ID: <291282.c2203263948@nixpkgs.nixlore.dev>
In-Reply-To: <291282@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#issuecomment-2203263948
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try with `nix build "github:nixos/nixpkgs/refs/pull/291282/head#libunistring"` (less rebuilds) or `nix build "github:nixos/nixpkgs/refs/pull/291282/merge#libunistring"`

```console
$ nix build "github:nixos/nixpkgs/refs/pull/291282/head#libunistring"

error:
       … while setting up the build environment

       error: getting attributes of path '/private/tmp/nix-build-mirrors-list.drv-1/build: Permission denied
```

```console
$ nix build "github:nixos/nixpkgs/refs/pull/291282/merge#libunistring"

error:
       … while setting up the build environment

       error: getting attributes of path '/private/tmp/nix-build-mirrors-list.drv-0/build: Permission denied
```
