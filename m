From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux Hardened Kernel unavailable config options from vanilla trakcing issue
Date: Wed, 25 Dec 2024 16:15:38 +0000
Message-ID: <365700.c2561941831@nixpkgs.nixlore.dev>
In-Reply-To: <365700@nixpkgs.nixlore.dev>
References: <365700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365700#issuecomment-2561941831
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SCHED_CLASS_EXT depends on DEBUG_INFO_BTF
CONFIG_DRM_PANIC_SCREEN_QR_CODE depends on CONFIG_RUST

but

DEBUG_INFO_BTF and RUST need GCC_PLUGIN_RANDSTRUCT to be disabled.

not sure if disabling GCC_PLUGIN_RANDSTRUCT will be good since it's a hardened kernel after all...
