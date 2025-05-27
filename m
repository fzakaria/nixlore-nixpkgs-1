From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.buildPackages.clippy
Date: Tue, 27 May 2025 17:43:39 +0000
Message-ID: <374230.c2913416634@nixpkgs.nixlore.dev>
In-Reply-To: <374230@nixpkgs.nixlore.dev>
References: <374230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374230#issuecomment-2913416634
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you're on Darwin, `pkgsLLVM` isn't supported outside of Linux currently. Darwin already uses a form of LLVM so there hasn't been any motivation to fix this on Darwin.
