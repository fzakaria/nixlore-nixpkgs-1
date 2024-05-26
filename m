From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp modules - removal of previous variants
Date: Sun, 26 May 2024 22:39:10 +0000
Message-ID: <304656.c2132418065@nixpkgs.nixlore.dev>
In-Reply-To: <304656@nixpkgs.nixlore.dev>
References: <304656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304656#issuecomment-2132418065
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We were possibly somewhat too optimistic that people read the 23.05 release notes.

We track nixos-unstable, and the usual expectation is that for things like this some deprecation warnings show up during evaluation and can be acted on before things break completely. This is very often not the case in nixpkgs, though.
