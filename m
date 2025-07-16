From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian, xapian-omega, python3Packages.xapian: 1.4.27 -> 1.4.28
Date: Wed, 16 Jul 2025 13:31:54 +0000
Message-ID: <400106.r3025053652@nixpkgs.nixlore.dev>
In-Reply-To: <400106@nixpkgs.nixlore.dev>
References: <400106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400106#pullrequestreview-3025053652
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Target branch is good now.

Pleaser remove `(cherry picked from commit 4dd46ae687516a2d380e178e7b5c57c476b50076)` from the commit message. This is the original commit targeting master, the hash does not reference any commit from upstream nixpkgs.

I'm not 100% sure about the commit message: Will this format, listing the 3 packages via `,` work for ofborg builds? I don't know, but I *think* it should be more like `{xapian,xapian-omega,python3Packages.xapian}: ...`.

In any case it should be `python3Packages` instead of `pythonPackages`.
