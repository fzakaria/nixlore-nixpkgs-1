From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix regress tests after tzdata update
Date: Sun, 15 Sep 2024 14:01:48 +0000
Message-ID: <342026.c2351606683@nixpkgs.nixlore.dev>
In-Reply-To: <342026@nixpkgs.nixlore.dev>
References: <342026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342026#issuecomment-2351606683
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Applying the patch from github via fetchurl is not possible, because the upstream patch includes some doc changes, which cause our build to fail.

We can't use `fetchpatch`'s `exclude` argument?
