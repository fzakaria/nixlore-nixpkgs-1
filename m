From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 22:27:44 +0000
Message-ID: <421466.r3014321894@nixpkgs.nixlore.dev>
In-Reply-To: <421466@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#pullrequestreview-3014321894
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These changes currently break the nixos test.

> This requires changing the depends/requires/after a bit, so that the main service and the worker share a RuntimeDirectory.

As this should already be the case, did you mean they should *not* share a RuntimeDirectory (which would also match your changes)? If so, why?
