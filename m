From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Tue, 28 May 2024 09:56:32 +0000
Message-ID: <315121.c2134814252@nixpkgs.nixlore.dev>
In-Reply-To: <315121@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#issuecomment-2134814252
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask why we assume that Risc-V uses an uncompressed kernel?

From the commit message:

> We assume RISC-V uses an uncompressed kernel in lib/systems/platforms.nix.  Since this is the first Linux version to support either xz or zstd compressed kernels on RISC-V, we can't change platforms.nix to match the other platforms without breaking builds of older kernel versions, so let's just preserve the old behaviour.
>
> We could in future decide to use gzip-compressed kernels on RISC-V, which is supported going back further.
