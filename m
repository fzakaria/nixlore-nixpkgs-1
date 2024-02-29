From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Thu, 29 Feb 2024 14:38:35 +0000
Message-ID: <289642.r1908948778@nixpkgs.nixlore.dev>
In-Reply-To: <289642@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#pullrequestreview-1908948778
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Haven't tried to build yet, but here are some initial notes.

Also to consider:

- `finalAttrs` style instead of `rec` style. Just grep Nixpkgs for some examples.
- Can we do without needing to copy-paste libraries into the build & output tree? Either patching the CMake script to link against system-supplied versions, or at least replacing the ones in the output tree with symlinks to the originals?
