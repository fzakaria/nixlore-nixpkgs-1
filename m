From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.0.0 -> 2.2.2
Date: Mon, 08 Apr 2024 18:35:01 +0000
Message-ID: <302427.c2043419347@nixpkgs.nixlore.dev>
In-Reply-To: <302427@nixpkgs.nixlore.dev>
References: <302427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302427#issuecomment-2043419347
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1 package failed to build:
> > ```
> > * ocamlPackages.torch
> > ```
> 
> Hm, not sure wahat to do about the ocaml package. @bcdarwin could you take a look?

Ocaml-torch hasn't been updated in a year or so, so not surprising it would eventually break. Happy for you to mark broken for now.
