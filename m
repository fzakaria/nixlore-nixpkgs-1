From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Mon, 29 Apr 2024 03:52:28 +0000
Message-ID: <292468.c2081846954@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081846954
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The drawbacks of with surpasses its slim benefits of squeezing some bytes. A new language construct, let it be a keyword, an operator or whatever, is what be need.

For now we cannot "remove" or even "deprecate" any language constructs by introducing a new one. Thus I think "introducing a new keyword or somehow" cannot resolve "overuse of `with`".

Think about it: if there are actually some RFCs accepted, then we must :

1. suggest contributors *use* the new syntax and
2.  *forbid* the legacy `with`


how can we achieve this?

Since we cannot "remove" something from a language, there are merely two approaches to keep the code clean:

1. Review the code by maintainers
5. Automated tooling

>Not a "let the CI do the checks" thing.

IMHO nixpkgs maintainers have more important things to do, e.g. 

1. fixup a broken package, 
2. testing the compabilites, ...
3. ...

So why not offload the "syntax checking" burden to automated tools?
