From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: add `glibcxxassertions` hardening flag
Date: Mon, 25 Aug 2025 22:46:54 +0000
Message-ID: <414987.c3221965372@nixpkgs.nixlore.dev>
In-Reply-To: <414987@nixpkgs.nixlore.dev>
References: <414987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414987#issuecomment-3221965372
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `gccNGPackages` hasn't yet implemented `hardeningUnsupportedFlags` or `hardeningUnsupportedFlagsByTargetPlatform` - I should probably tell someone. It looks like a step in the right direction, but I don't think this will be able to perform c++ lib detection until we decide upon a standard `stdenv` attr for it a la `stdenv.cc`.

Apart from a straight rebase, this PR hasn't changed since posting.
