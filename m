From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvmfr: No longer compiles with kernel 6.13 due to MODULE_IMPORT_NS change
Date: Tue, 11 Feb 2025 07:39:34 +0000
Message-ID: <379503.c2650029541@nixpkgs.nixlore.dev>
In-Reply-To: <379503@nixpkgs.nixlore.dev>
References: <379503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379503#issuecomment-2650029541
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'm adding additional kernel patches too and couldn't figure out how to adapt that to the overlay syntax, but I can confirm that patching nixpkgs directly fixes the issue (so the `fetchpatch` block works at least).

I'm guessing the nanosvg patch is only needed for git `looking-glass-client`. As B7-RC1 still works with just the kernel patch.
