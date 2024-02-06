From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 15:16:37 +0000
Message-ID: <286578.c1930021829@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1930021829
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not to give you false hope, but in general I would recommend to split out refactorings from the actual change, into separate commits, because there's a lot going on in the diff that's not essential.

Naturally, which is why the commit message says it's a proof-of-concept implementation and why I repeatedly state that the implementation is not complete and, in fact, it's broken 😃
