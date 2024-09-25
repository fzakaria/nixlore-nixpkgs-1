From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: drop requiredKernelConfig
Date: Wed, 25 Sep 2024 07:44:16 +0000
Message-ID: <328442.c2373310489@nixpkgs.nixlore.dev>
In-Reply-To: <328442@nixpkgs.nixlore.dev>
References: <328442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328442#issuecomment-2373310489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's reasonable to drop `system.requiredKernelConfig` since it's not enforced on nixpkgs kernels anyway.
> 
> Are we happy with the ergonomics of `boot.kernel.features`? Could most of the `requiredKernelConfig` checks be migrated to use `boot.kernel.features`?

I think so, if someone wants to do it, they can get the needed options from here or even better the latest kernel module options from the respective upstream project. Until then it's dead code.
