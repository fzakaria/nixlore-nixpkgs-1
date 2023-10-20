From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Fri, 20 Oct 2023 08:56:41 +0000
Message-ID: <261798.rc1366684909@nixpkgs.nixlore.dev>
In-Reply-To: <261798.patch.36eff4f43199@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.patch.36eff4f43199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1366684909
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/meson.section.md b/doc/hooks/meson.section.md
> @@ -12,11 +12,11 @@ By default, `enableParallelBuilding` is enabled as Meson supports parallel build
>  
>  Controls the flags passed to `meson setup`.
>  
> -##### `mesonCheckFlags` {#mesoncheckflags}

The headers where `###` and `####` for no apparent reason. I fixed them to be consistent.
