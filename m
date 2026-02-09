From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic/setup.sh: extract Make logic
Date: Mon, 09 Feb 2026 19:13:21 +0000
Message-ID: <298838.c3873407962@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838#issuecomment-3873407962
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `makeInstall` means "install with make" (not "make the install process").

I thought `makeInstall` means "Run `make install` but with all the stdenv variables magic" :).

> `scriptConfigure` means "configure with script" and 

But what script is that referring to? 

> the existing `cmakeConfigurePhase`

There is no `Script` here...
