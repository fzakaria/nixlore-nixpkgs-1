From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "Official" Compilers Team
Date: Tue, 24 Sep 2024 17:05:05 +0000
Message-ID: <344078.c2371851174@nixpkgs.nixlore.dev>
In-Reply-To: <344078@nixpkgs.nixlore.dev>
References: <344078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344078#issuecomment-2371851174
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Matrix invite](https://matrix.to/#/!kxOJEqURGkuOHTRRQB:matrix.org?via=matrix.org&via=tchncs.de&via=nixos.org), it's fairly active.

Thanks!  At a glance that seems to be mostly discussion of llvm/gcc stuff?  I'm sure that's a subject that needs a forum, since nixpkgs abstracts the compiler in `stdenv`, and there are a lot of tricky details.

I think what @Mic92 suggested covers this pretty well:
> I also think the scope of a compiler team is set a bit too broad. I would say an stdenv team is better (gcc, clang, binutils, cc-wrapper).

So it would be specifically for stdenv+CC stuff. 

Maybe it would also be useful to have a forum/team for:

`stdenvNoCC` -> language-agnostic stdenv stuff, build-support, etc.

Assuming there isn't one already.
