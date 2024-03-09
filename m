From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Sat, 09 Mar 2024 09:26:27 +0000
Message-ID: <292468.c1986805834@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1986805834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also yet to see a *good* reason why the 5 lines of the (usually trivial) `meta` attribute are somehow too large of a scope to sensibly apply `with`.

For entire package definitions or modules, that reason is easy to find as their code usually is not trivial where non-intuitive `with;` bugs can creep up comparatively easily. (I've been bitten by a file-global `with;` triggering infinite recursion a few weeks ago again.)  
For rather small trivial scopes such as individual lists or a small attrset, this reason does not apply.
