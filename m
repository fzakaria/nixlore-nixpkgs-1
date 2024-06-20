From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbsd.libc: Create from constituent pkgs not hack
Date: Thu, 20 Jun 2024 20:03:55 +0000
Message-ID: <321301.rc1648069349@nixpkgs.nixlore.dev>
In-Reply-To: <321301.rc1648060255@nixpkgs.nixlore.dev>
References: <321301@nixpkgs.nixlore.dev> <321301.rc1648060255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321301#discussion_r1648069349
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
> @@ -1,102 +1,52 @@
> [...]
> -    make -C $BSDSRCDIR/lib/libutil $makeFlags install
> -
> -    make -C $BSDSRCDIR/lib/librt $makeFlags
> -    make -C $BSDSRCDIR/lib/librt $makeFlags install
> +  outputs = [
> +    "out"
> +    "dev"
> +    "man"

Yes!
