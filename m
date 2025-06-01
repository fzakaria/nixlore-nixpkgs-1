From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] workflows: cancel running jobs on pull request updates
Date: Sun, 01 Jun 2025 13:36:06 +0000
Message-ID: <412946.c2927242549@nixpkgs.nixlore.dev>
In-Reply-To: <412946@nixpkgs.nixlore.dev>
References: <412946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412946#issuecomment-2927242549
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs manual job fails with:

```
error: pypy 3.9 has been removed, use pypy 3.10 instead
```

Certainly unrelated to this PR, but I wonder when that broke on 24.11.

Edit: Seems to have happened before on master, too: https://github.com/NixOS/nixpkgs/pull/370527#issuecomment-2576098675

Edit: Fix in #412950
