From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Sun, 10 Dec 2023 12:47:55 +0000
Message-ID: <272967.c1848955942@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1848955942
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. The Nix packaging has improved between 0.18 and 0.18.1. There is no `GERBIL_HOME` business in the current packaging, but maybe there was in 0.18? October is so far away, I don't remember. (But `git` does, and it looks like the `GERBIL_HOME` was already removed between 0.17 and 0.18, which should be the time we started supporting creating executables in Nix.)

@holmesmr Can you try the latest 0.18.1 from nixpkgs `master`? It works for me and hopefully should work for you. Weird that it doesn't work for you in 0.18.
