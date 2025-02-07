From: "computerdane" <computerdane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-pidff: 0.0.12 -> 0.1.0
Date: Fri, 07 Feb 2025 03:12:07 +0000
Message-ID: <378723.c2641832380@nixpkgs.nixlore.dev>
In-Reply-To: <378723@nixpkgs.nixlore.dev>
References: <378723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378723#issuecomment-2641832380
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually correction it seems that 5.4 is failing due to missing `kernel/minmax.h`.
> 
> It looks like Libre 6.13 is just broken itself, its failing the actual just kernel build due to `/nix/store/acjcsq0iim1lg14f8jvka05dhhz70c2c-stdenv-linux/setup: line 1726: /nix/store/idw4r8rx434h2zbz2d5qqsv130l7k2yw-branches-r19683/6.13/deblob-6.13: No such file or directory`
> 
> I'll make a change that marks 5.4 as broken due to the missing headers, however I'm going to mark it as requiring kernel 5.10 or newer since that's the lowest successful build on a kernel.

yeah thats a good idea, lgtm!
