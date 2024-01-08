From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iprover:_3.1_=E2=86=92_3.8.1?=
Date: Mon, 08 Jan 2024 08:52:33 +0000
Message-ID: <278457.c1880591547@nixpkgs.nixlore.dev>
In-Reply-To: <278457@nixpkgs.nixlore.dev>
References: <278457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278457#issuecomment-1880591547
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `z3` doesn't let this actually work on Darwin?

Indeed, something’s wrong with the `z3` package with OCaml support on Darwin. I’m not able to extract any useful information from the build log: what is actually failing?
