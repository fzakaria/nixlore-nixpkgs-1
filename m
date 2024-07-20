From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add two parameters to genericBuild to control errors
Date: Sat, 20 Jul 2024 03:14:26 +0000
Message-ID: <328573.c2240885627@nixpkgs.nixlore.dev>
In-Reply-To: <328573@nixpkgs.nixlore.dev>
References: <328573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328573#issuecomment-2240885627
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is wild. What is the _raison d'étre_ of this?

Like other languages, reducing compilation errors and warnings is a way to improve code quality.

In addition, currently, `nix build` succeeds even if native compilation for some files fails, which is confusing to say the least.  See https://github.com/NixOS/nixpkgs/pull/328400#pullrequestreview-2187973036
