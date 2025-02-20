From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: expose tag/release changelogs in meta
Date: Thu, 20 Feb 2025 00:18:33 +0000
Message-ID: <383154.c2670072551@nixpkgs.nixlore.dev>
In-Reply-To: <383154@nixpkgs.nixlore.dev>
References: <383154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383154#issuecomment-2670072551
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested with `unsafeGetAttrPos` on various attributes in `meta` to see if it is not affected by the `//`? https://search.nixos.org relies on `unsafeGetAttrPos`
