From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyexcel-ods, pythonPackages.pyexcel-xls: migrate to pynose, pep517 builder
Date: Tue, 09 Jul 2024 17:20:56 +0000
Message-ID: <325825.c2218272127@nixpkgs.nixlore.dev>
In-Reply-To: <325825@nixpkgs.nixlore.dev>
References: <325825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325825#issuecomment-2218272127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rewriting the entire test suite of anything that uses `nose` feels like the wrong approach.

It's almost a drop-in replacement. The necessary changes could be made using sed.
