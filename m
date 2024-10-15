From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.gettext
Date: Tue, 15 Oct 2024 19:16:31 +0000
Message-ID: <348658.c2414818295@nixpkgs.nixlore.dev>
In-Reply-To: <348658@nixpkgs.nixlore.dev>
References: <348658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348658#issuecomment-2414818295
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thread found by searching the error [lists.openembedded.org/g/openembedded-core/topic/72391614](https://lists.openembedded.org/g/openembedded-core/topic/72391614)
> 
> Patch add [openembedded/openembedded-core@d32626c](https://github.com/openembedded/openembedded-core/commit/d32626c3c5b034b72495c2949b3e94ca55f04a9b)
> 
> Patch revert [openembedded/openembedded-core@d922ccd](https://github.com/openembedded/openembedded-core/commit/d922ccdb79a386c2ea6004520d76277bc8867fcb)
> 
> All from 2020 though

Their issue was caused by the accidental addition of https://marc.info/?l=glibc-alpha&m=150511271003225&w=2
