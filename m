From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Versions of Nix >= 2.4 disappear from nixpkgs frequently
Date: Fri, 01 Dec 2023 00:35:48 +0000
Message-ID: <271321.c1835123029@nixpkgs.nixlore.dev>
In-Reply-To: <271321@nixpkgs.nixlore.dev>
References: <271321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271321#issuecomment-1835123029
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream backport policy](https://nixos.org/manual/nix/stable/release-notes/release-notes.html?highlight=backport#nix-release-notes):

> Bugfixes can be backported on request to previous Nix releases. We typically backport only as far back as the Nix version used in the latest NixOS release, which is announced in the [NixOS release notes](https://nixos.org/manual/nixos/stable/release-notes#ch-release-notes).

I'll add that backporting can be a lot of work, which is perhaps better spent on improvements that stick around - ie the master branch; tests, features, docs, etc. If the community wants to help out with backports, doing something like this might be feasible, although the same opportunity cost remains.

All that said, I'd say if you (anyone) want it, go for it.
