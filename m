From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 15:22:27 +0000
Message-ID: <329667.c2248293683@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#issuecomment-2248293683
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Charmcraft appears to be broken, but I think that's unrelated to this PR and I'll try to address that seperately.

What's the error message?

> FWIW I can make `charmcraft` work properly with the following diff, which could be included here too?

Why does adding setuptools help? The dependency on pkg_resources was removed in https://github.com/canonical/charmcraft/commit/37197f53c0cf0f3249d3fef9e42080c3af05d2f5.
