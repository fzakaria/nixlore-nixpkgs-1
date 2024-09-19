From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xen: cleanup, code quality improvements
Date: Thu, 19 Sep 2024 01:02:57 +0000
Message-ID: <342915.rc1765956456@nixpkgs.nixlore.dev>
In-Reply-To: <342915.rc1765953480@nixpkgs.nixlore.dev>
References: <342915@nixpkgs.nixlore.dev> <342915.rc1765953480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342915#discussion_r1765956456
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch b/pkgs/applications/virtualization/xen/generic/0000-xen-ipxe-src-generic.patch
> @@ -1,6 +1,6 @@
>  Hack to make etherboot use pre-fetched iPXE.
>  
> -diff --git a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile
> +diff a/tools/firmware/etherboot/Makefile b/tools/firmware/etherboot/Makefile

Actually that probably should be kept due to the index. My bad.
