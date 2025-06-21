From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 17:28:24 +0000
Message-ID: <413892.rc2160095595@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2133796019@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2133796019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160095595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/nixos-tests-for-files.nix b/maintainers/nixos-tests-for-files.nix

> It's just a convenience wrapper really, and I would expect it to be called by CI and maintainers.
> `maintainers/scripts/` seems like the right place for that. I just forgot to add `/scripts`.

I think the script is placed correctly in `maintainers/scripts` right now, but I don't think this should be the entry-point for OfBorg. Everything in `maintainers/scripts` should be free to change their interfaces easily, to make the scripts more useful for regular use.

This doesn't need to be figured out in this PR, though. But, we should think about this with https://github.com/NixOS/nixpkgs/issues/272591 in mind, before taking steps on the OfBorg side.
