From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:53:09 +0000
Message-ID: <311836.rc1601228702@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.888dee445d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601228702
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    "lib/librpcsvc"
> +    "lib/librpcsvc"
> +    "lib/librthread"
> +    "lib/libutil"
> +  ];
> +
> +  patches = [
> +    # NetBSD's make usess `${variable:tl}` not `${variable:L}`.

Could we move this into the patch file (everything at the start is interpreted as a comment) so the explanation lives closer to the code change?
