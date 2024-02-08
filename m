From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jujutsu: 0.13.0 -> 0.14.0
Date: Thu, 08 Feb 2024 10:17:20 +0000
Message-ID: <287148.r1869756044@nixpkgs.nixlore.dev>
In-Reply-To: <287148@nixpkgs.nixlore.dev>
References: <287148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287148#pullrequestreview-1869756044
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GitHub isn't letting me comment this on the `postInstall` phase for some reason.

Quoting from the release notes:

> `jj util completion` now takes the shell as a positional argument, not a flag. the previous behavior is deprecated, but supported for now. it will be removed in the future.

We should therefore migrate our package to use that.
