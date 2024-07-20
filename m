From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 09:31:37 +0000
Message-ID: <328582.rc1685339594@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.8d347301212d@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.8d347301212d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685339594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
> @@ -0,0 +1,56 @@
> [...]
> +
> +unset LD_LIBRARY_PATH
> +export PATH=$out/bin
> +
> +# sanity check
> +$out/bin/true || exit 1
> +
> +# scorched earth

Could you change this line to something that explains in a sentence what this loop does?
