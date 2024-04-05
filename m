From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 05 Apr 2024 01:44:54 +0000
Message-ID: <293838.c2038602201@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2038602201
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What about assembly?
> 
> unless you are using import-from-derivation (which is banned in nixpkgs), assembly will never be interpreted at eval time, only at build time.
> 

Irrelevant. There is nothing hindering someone to write code like "throw when host is not x86" when facing a `fromSource`.

> font glyphs are binary data, not binary code.

Data-code distinction lose most of its explanatory power since before [the first worm](https://www.fbi.gov/news/stories/morris-worm-30-years-since-first-major-attack-on-internet-110218), passing through undergrounds like Forth, Lisp and [Phrack](http://phrack.org/archives/issues/49/14.txt), and nowadays with the dreadful xzdoor.

Further it misses the point I tried to convey: a non-`fromSource` can evaluate despite not being `fromSource`.

Nonetheless my catastrophic example does not affect the argument: neither `fromSource` implies `src` will eval, nor non-`fromSource` implies `src` will break.
