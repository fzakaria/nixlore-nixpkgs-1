From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Wed, 19 Jun 2024 20:59:59 +0000
Message-ID: <289684.c2179450394@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-2179450394
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a precompiled binary. It is:
- pre-rendered sphinx-generated manpages
- pre-rendered json files containing a list of user agents, vs checking a prerendered json file into nixpkgs.git
- byte-identical copies of some assets included in the release tarball vs downloaded via their own fetchFromGitHub and `shutil.copy`d in


Please.

Explain to me what your ideological purge of pre-rendered manpages is about.
