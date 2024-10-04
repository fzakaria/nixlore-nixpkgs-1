From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.linux
Date: Fri, 04 Oct 2024 17:37:32 +0000
Message-ID: <321667.c2394242177@nixpkgs.nixlore.dev>
In-Reply-To: <321667@nixpkgs.nixlore.dev>
References: <321667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321667#issuecomment-2394242177
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a kernel patch which does implement some flags. However, it doesn't look like it's going to be accepted so I wonder if a patch which adds static would get accepted. The current idea right now is to get ld wrapper to remove the dynamic linker flag when not needed and/or get LLVM lld to have similar behavior to GNU ld.
