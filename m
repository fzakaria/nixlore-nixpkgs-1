From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sat, 11 Jan 2025 15:55:59 +0000
Message-ID: <365428.c2585310599@nixpkgs.nixlore.dev>
In-Reply-To: <365428@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#issuecomment-2585310599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like we need a release of [Mic92/nix-update#311](https://github.com/Mic92/nix-update/pull/311) to make the updating work for the merged derivation.

I tested the new `--subpackage` option - but this is designed for a different use-case. It only works when the source repository is the same for the two derivations, but in this case it's a different repo.

I don't see any way to automate updates for multiple packages at the same time, right now. There is an open ticket here though: https://github.com/nix-community/nixpkgs-update/issues/29 - that seems to be better.

In short: I don't see any benefit to undo the split. It won't help with updating.
