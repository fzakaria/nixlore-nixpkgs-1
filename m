From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix unbound NIX_LOG_FD in `nix develop`
Date: Mon, 29 Jul 2024 13:27:30 +0000
Message-ID: <330830.c2255950546@nixpkgs.nixlore.dev>
In-Reply-To: <330830@nixpkgs.nixlore.dev>
References: <330830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330830#issuecomment-2255950546
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>```
>direnv: using flake
>```

@drupol, IIRC nix-direnv (ab)uses `nix develop`, so probably the same underlying issue (but with more layers of abstractions on top)…
