From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-examples: don't propagate ruff
Date: Wed, 31 Jan 2024 21:34:31 +0000
Message-ID: <285350.c1920008530@nixpkgs.nixlore.dev>
In-Reply-To: <285350@nixpkgs.nixlore.dev>
References: <285350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285350#issuecomment-1920008530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't ruff propagated via `--replace "'ruff'" "'${ruff}/bin/ruff'"` anyway?

That's not the same though, is it?
