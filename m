From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/binfmt: Add support for using statically-linked QEMU (continuation of #160802)
Date: Tue, 28 May 2024 12:58:02 +0000
Message-ID: <300070.rc1617202331@nixpkgs.nixlore.dev>
In-Reply-To: <300070.patch.d01bb6a1f7b8@nixpkgs.nixlore.dev>
References: <300070@nixpkgs.nixlore.dev> <300070.patch.d01bb6a1f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300070#discussion_r1617202331
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/user-static.nix b/pkgs/applications/virtualization/qemu/user-static.nix
> @@ -0,0 +1,53 @@
> [...]
> +    smbdSupport = false;
> +    tpmSupport = false;
> +    uringSupport = false;
> +    capstoneSupport = false;
> +    enableDocs = false;
> +    enableTools = false;
> +    enableBlobs = false;
> +    hostCpuTargets = qemuTargets;

This is somewhat redundant with https://github.com/NixOS/nixpkgs/pull/300070/files#diff-2165823a8d82c5dd1353601bd290df8bd431f9ee2096750d9ef655cf5d251998L256-L274, right? I think it might be nice if only one of the two could be kept.
