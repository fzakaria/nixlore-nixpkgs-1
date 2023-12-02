From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Advanced Copy (advcpmv)
Date: Sat, 02 Dec 2023 11:47:14 +0000
Message-ID: <271508.c1837129073@nixpkgs.nixlore.dev>
In-Reply-To: <271508@nixpkgs.nixlore.dev>
References: <271508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271508#issuecomment-1837129073
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a hand, it can simply be treated as a `overrideAttrs`, or even better, a NUR-like overlay.

On the other hand, coreutils is a core (pun not intended) package for Nixpkgs, a dependency for things from fetchers to stdenvs.
Modifying it has the potential to be a mass-rebuiding mess.
Indeed, patches for coreutils should be "vendored".

Let's try.
