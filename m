From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: expose tag/release changelogs in meta
Date: Wed, 26 Feb 2025 14:51:09 +0000
Message-ID: <383154.c2685296447@nixpkgs.nixlore.dev>
In-Reply-To: <383154@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154#issuecomment-2685296447
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested with `unsafeGetAttrPos` on various attributes in `meta` to see if it is not affected by the `//`? https://search.nixos.org relies on `unsafeGetAttrPos`

It points to the fetcher for the attributes populated by `fetchFromGitHub` and to the correct file positions for the ones given explicitly, so the attrset merging doesn't seem to bother `unsafeGetAttrPos`
