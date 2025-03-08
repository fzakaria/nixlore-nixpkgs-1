From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.libsysinfo: init
Date: Sat, 08 Mar 2025 20:48:14 +0000
Message-ID: <387377.rc1986152078@nixpkgs.nixlore.dev>
In-Reply-To: <387377.patch.6813f7fdaaa4@nixpkgs.nixlore.dev>
References: <387377@nixpkgs.nixlore.dev> <387377.patch.6813f7fdaaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387377#discussion_r1986152078
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libsysinfo.nix
> @@ -0,0 +1,51 @@
> [...]
> +      --replace-fail '%%PORTVERSION%%' "${version}"
> +
> +    mkdir -p $out/include/sys
> +    ln -s ../sysinfo.h $out/include/sys/sysinfo.h
> +  '';
> +
> +  meta.platforms = lib.platforms.freebsd;
> +  meta.description = "GNU libc's sysinfo port for FreeBSD";

Please include: `description`, `maintainers` and `license`
