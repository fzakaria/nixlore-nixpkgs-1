From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: add installation of libgloss for embedded targets
Date: Mon, 13 Jan 2025 22:32:04 +0000
Message-ID: <367275.c2588362232@nixpkgs.nixlore.dev>
In-Reply-To: <367275@nixpkgs.nixlore.dev>
References: <367275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367275#issuecomment-2588362232
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The nano.spec doesn't contain explicit reference to libm as it did for libgloss

seems like newlib contains two different files called `nano.specs`. In the riscv32 one, the libm substitution seems to be there: https://sourceware.org/git/?p=newlib-cygwin.git;a=blob;f=libgloss/riscv/nano.specs;h=e12e31384241c58a5a07341a0f7cebc4fac9ed20;hb=refs/heads/main#l18

I also verified with my build again and it needs it.

I'll merge this now, thanks for contributing!
