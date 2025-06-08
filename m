From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: switch to mimalloc
Date: Sun, 08 Jun 2025 02:59:35 +0000
Message-ID: <414852.c2953463481@nixpkgs.nixlore.dev>
In-Reply-To: <414852@nixpkgs.nixlore.dev>
References: <414852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414852#issuecomment-2953463481
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I never did get the nixos test to succeed on aarch64-linux with the fix I proposed in https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2944288489. I could not determine if that was because it was flaky or if my approach was bad seeing how paperless-ngx seems to also be flaky on hydra. This fix also however exhibit the the same errors on my setup. https://github.com/NixOS/nixpkgs/pull/414234 on the other hand succeeds...

In general I _would_ prefer to do as little patching as possible, both due to the reduced maintenance burden, but also due to me preferring to let upstream control how their program should behave, seeing as they will have to deal with the brunt of bug reports. But seeing as how it simply doesn't seem to work I think i'm going to have to prefer the patch by k900
