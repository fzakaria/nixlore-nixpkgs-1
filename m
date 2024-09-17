From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Tue, 17 Sep 2024 13:02:57 +0000
Message-ID: <342529.c2355714302@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2355714302
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc https://github.com/NixOS/nixpkgs/issues/83884

I think that this should at least be based on `unfreeRedistributable` rather than `unfree` in general, even if it’s not built on the main Hydra itself, since touching non‐redistributable packages is a minefield, even if you don’t redistribute them (we often use `lib.licenses.unfree` to represent “you cannot build this package without committing a copyright violation”).

I’ll also link my own https://github.com/NixOS/nixpkgs/issues/83884#issuecomment-2241222950, although if it is for third‐parties to build on their own infrastructure, especially without redistribution, then just a warning about the risks may be enough.
