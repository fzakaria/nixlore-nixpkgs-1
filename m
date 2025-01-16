From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler: backport patch for unix 32bit type size issue
Date: Thu, 16 Jan 2025 19:54:14 +0000
Message-ID: <374323.r2557172745@nixpkgs.nixlore.dev>
In-Reply-To: <374323@nixpkgs.nixlore.dev>
References: <374323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374323#pullrequestreview-2557172745
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd probably have DRY the comment + fetchPatch into its own .nix file and then `import`, but 8.10 is close to being gone anway

Reviewed-by: alexfmpe <alexfmpe@users.noreply.github.com>
