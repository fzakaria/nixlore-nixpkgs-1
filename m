From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Documentation: boot.loader.limine.additionalFiles
Date: Tue, 19 Aug 2025 00:24:06 +0000
Message-ID: <422363.c3198803896@nixpkgs.nixlore.dev>
In-Reply-To: <422363@nixpkgs.nixlore.dev>
References: <422363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422363#issuecomment-3198803896
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd consider this an implementation bug more than a documentation bug, especially since there are several things people would want to place in `/boot/EFI`, which is currently impossible. This would include things like memtest, or in my case a rescue boot image (which I'd rather keep in `/boot/EFI/Linux` to maximise compatibility if switching bootloaders).
