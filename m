From: "NoidoDev" <NoidoDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: 'lisp-modules' in the nixpkgs
Date: Wed, 28 Aug 2024 19:20:18 +0000
Message-ID: <334006.c2316086636@nixpkgs.nixlore.dev>
In-Reply-To: <334006@nixpkgs.nixlore.dev>
References: <334006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334006#issuecomment-2316086636
X-GitHub-Login: NoidoDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. It has been resolved. It had nothing to do with NixPKGS. Sorry for the fuss. 

I jumped from “error with Lisp” to the idea that this must be related to the OS userland itself, because I had this idea in the back of my head that it is written in Lisp. I know how Lisp looks like, so I know the nix-config isn’t Lisp, but I somehow thought it was used under the hood. Because I first wanted to use Guix.

Anyways. It was just some packages I needed to deactivate, now it works. It was most likely one of those:
#emacsPackages.sqlite
#lispPackages.sqlite
