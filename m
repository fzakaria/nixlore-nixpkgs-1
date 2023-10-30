From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Mon, 30 Oct 2023 21:20:03 +0000
Message-ID: <264433.rc1376815469@nixpkgs.nixlore.dev>
In-Reply-To: <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.patch.48dbb2ae90be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376815469
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +dependencies. NixOS provides several tools that automate or otherwise
> +accommodate this task.
> +
> +## Dynamic linkage issues {#sec-fhs-dynamic-linkage}
> +
> +Dynamically linked native programs built for "FHS" environments expect to find
> +the so-called "dynamic linker" in a fixed location, e.g.
> +`/lib64/ld-linux-x86-64.so.2` depending on the platform. They might also expect

I think it might make sense to describe that nix-built binaries have something like `/nix/store/00000000000000000000000000000000-glibc-2.xx-xx/lib/ld-linux-x86-64.so.2` set as dynamic linker.
