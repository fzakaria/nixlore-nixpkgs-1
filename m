From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.tsme-test: init at 6.6.68-unstable-2022-12-07
Date: Sun, 27 Oct 2024 22:44:45 +0000
Message-ID: <351062.r2397643265@nixpkgs.nixlore.dev>
In-Reply-To: <351062@nixpkgs.nixlore.dev>
References: <351062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351062#pullrequestreview-2397643265
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, LGTM :)

Build with latest kernel and checked with `modinfo`:
> filename:       result/lib/modules/6.11.5/extra/tsme-test.ko
description:    TSME test module
license:        GPL
author:         Advanced Micro Devices, Inc.
depends:        
retpoline:      Y
name:           tsme_test
vermagic:       6.11.5 SMP preempt mod_unload 
parm:           debug: print extra debug information - any non-zero value (uint)

Reviewed-by: zi3m5f <zi3m5f@users.noreply.github.com>
