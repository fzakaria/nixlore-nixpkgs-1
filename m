From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mmdebstrap: init at 1.4.0
Date: Sun, 26 Nov 2023 13:47:20 +0000
Message-ID: <270095.rc1405403330@nixpkgs.nixlore.dev>
In-Reply-To: <270095.patch.1523a9e52245@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev> <270095.patch.1523a9e52245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095#discussion_r1405403330
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    mv mmdebstrap $out/bin/
> +    mv mmdebstrap-autopkgtest-build-qemu $out/bin/
> +    mv tarfilter $out/bin/mmtarfilter
> +
> +    mkdir -p $out/man/man1/
> +    mv mmdebstrap.1 $out/man/man1/
> +    mv mmdebstrap-autopkgtest-build-qemu.1 $out/man/man1/
> +    mv tarfilter.1 $out/man/man1/mmtarfilter.1

Manpages are installed via `installManPage` from the `installShellFiles` package.
