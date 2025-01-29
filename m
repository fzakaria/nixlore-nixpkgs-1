From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: improve mismatching class error mesage
Date: Wed, 29 Jan 2025 21:23:17 +0000
Message-ID: <377345.c2622882695@nixpkgs.nixlore.dev>
In-Reply-To: <377345@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345#issuecomment-2622882695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's also a valid direction to take, though I'd still want characterization testing to avoid mistakes in the real error message text.
Tests breaking would be an occasional small inconvenience that is outweighed by the benefit of actually checking the whole thing, and - what I think is most significant - not having to engineer more complexity into the errors.

I do think codes could be useful for constructing documentation URLs that have very elaborate guides on how to resolve those specific errors. That way we can newcomers excellently without spending whole terminal screens on errors where one or a couple of lines would do in the majority of cases.
