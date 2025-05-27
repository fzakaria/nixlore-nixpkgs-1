From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Tue, 27 May 2025 20:00:17 +0000
Message-ID: <393287.c2913857279@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2913857279
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bug of ignoring the first argument has been resolved in limine 9.2.2 As far as i'm aware

When I tested on 9.2.2, it enabled the usage of multiboot2 successfully (which I recall being one of the expected outcomes), the first-argument issue was still present though. I suspect it will need some special handling, GRUB must be doing something different here which Xen expects which isn't explicitly documented, as I couldn't reproduce the problem with anything other than Xen in my (limited) testing. So I was going to follow up on that later and try and work out what's going on. If you've done testing though which shows some promising results, I'd be happy to re-test.
