From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Sat, 03 May 2025 08:11:25 +0000
Message-ID: <405256.c2863185407@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185407
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Recent version of the mount_namespace(7) man page](https://man7.org/linux/man-pages/man7/mount_namespaces.7.html#:~:text=Mounts%20that%20come%20as%20a%20single%20unit%20from%20a%20more%20privileged%0A%20%20%20%20%20%20%20%20%20%20%20%20mount%20namespace%20are%20locked%20together) have some info on the locked mount stuff too.
