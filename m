From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.0 -> 1.9.1, build from source
Date: Wed, 13 Nov 2024 00:17:41 +0000
Message-ID: <352329.r2431188334@nixpkgs.nixlore.dev>
In-Reply-To: <352329@nixpkgs.nixlore.dev>
References: <352329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352329#pullrequestreview-2431188334
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Impressive, I suspect there have been a lot of fixes upstream to make it easier these days. It overall looks OK to me. But we'll have to see how this shakes out; it's possible the maintenance burden will be greater, and this approach will be more fragile &mdash; but maybe it will remain relatively stable too; I've seen it go both ways.

A future update I'd like to see with expressions like this is an update script to try and handle all the tedious logic like `outputHashes` handling, and so that the Ryan bot can do work for us. But I'm not going to block the PR on that.

Reviewed-by: thoughtpolice <thoughtpolice@users.noreply.github.com>
