From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 12:58:17 +0000
Message-ID: <382440.c2661421056@nixpkgs.nixlore.dev>
In-Reply-To: <382440@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#issuecomment-2661421056
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think any other packages depends on this one.

IIUC, all packages in by-name should be in the list of packages that are evaluated.

> If you look at the ofborg output it definitely rebuilt incus-ui and the tests.

This only depends on the commit prefix, not on eval.
