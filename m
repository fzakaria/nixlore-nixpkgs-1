From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: improve mismatching class error mesage
Date: Sat, 08 Feb 2025 16:56:45 +0000
Message-ID: <377345.c2645843132@nixpkgs.nixlore.dev>
In-Reply-To: <377345@nixpkgs.nixlore.dev>
References: <377345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377345#issuecomment-2645843132
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > characterization testing

I just remembered that we test against multiple Nix versions, which might complicate this, as we don't have a way to accurately extract _only_ the expression-provided message string.
I'm ok to keep testing the way we do for some time :)
