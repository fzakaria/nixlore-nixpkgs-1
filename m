From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blastem: init at 0.6.2-unstable-2024-03-31
Date: Mon, 01 Jul 2024 09:38:39 +0000
Message-ID: <301312.c2199689704@nixpkgs.nixlore.dev>
In-Reply-To: <301312@nixpkgs.nixlore.dev>
References: <301312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301312#issuecomment-2199689704
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't build on aarch64-linux:
> 
> ```
> > Makefile:260: *** aarch64 is not a supported architecture.  Stop.
> ```
> 
> See https://github.com/NixOS/nixpkgs/pull/301312/checks?check_run_id=23660861694

This is ok, blastem is i386/x86_64 only: https://www.retrodev.com/blastem/.
