From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] haskellPackages: Stackage 23.19 -> 23.21
Date: Wed, 14 May 2025 18:03:07 +0000
Message-ID: <404362.c2881091439@nixpkgs.nixlore.dev>
In-Reply-To: <404362@nixpkgs.nixlore.dev>
References: <404362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404362#issuecomment-2881091439
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [a6fc1b0](https://github.com/NixOS/nixpkgs/commit/a6fc1b0875b79c2075f4a608fe1990178c2edda5) looks to alter the sort order in some files, is that expected?

Looked into it: Yes, that was expected. In #401492 we fixed the `mark-broken.sh` script, but didn't run the script, yet. This was the first run after, so the sorting kicked in.
