From: "binarious" <binarious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Wed, 08 May 2024 21:05:01 +0000
Message-ID: <305026.c2101464709@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2101464709
X-GitHub-Login: binarious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that added the build of vikunja fails in the buildPhase:
> ERR_PNPM_PATCH_FAILED  Could not apply patch /build/source/frontend/patches/flexsearch@0.7.31.patch to /build/source/frontend/node_modules/.pnpm/flexsearch@0.7.31_patch_hash=bfn3sngfuhktmdj7jgl3ejl35y/node_modules/flexsearch
