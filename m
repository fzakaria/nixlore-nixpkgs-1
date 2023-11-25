From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Sat, 25 Nov 2023 08:50:51 +0000
Message-ID: <264433.rc1404807070@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1404807070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,198 @@
> [...]
> +the so-called "dynamic linker" in a fixed location, e.g.
> +`/lib64/ld-linux-x86-64.so.2` depending on the platform. They might also expect
> +a number of "system" libraries to be provided by the environment. In "FHS"
> +distributions these are deployed in `/usr/lib`, and paths to them are
> +discovered by the dynamic linker through the `/etc/ld.so.conf` file. These
> +files are not available in NixOS by default.
> +
> +NixOS provides the `programs.nix-ld.enable` option which deploys a proxy where

```suggestion
NixOS provides the [](#programs.nix-ld.enable) option which deploys a proxy where
```
