From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 29 Aug 2025 09:25:41 +0000
Message-ID: <393287.c3236366302@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3236366302
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed after a few more system builds that there is now a discrepancy between the generations being built with Xen and the generations being processed by Limine - so I need to look into this and most likely add an additional check to ensure that a generation being built in the Limine install script actually has Xen files and not just check for the bootspec
