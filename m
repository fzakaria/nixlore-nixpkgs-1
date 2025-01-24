From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_111{,-bin}: 1.11.2 -> 1.11.3
Date: Fri, 24 Jan 2025 03:36:59 +0000
Message-ID: <375930.c2611483011@nixpkgs.nixlore.dev>
In-Reply-To: <375930@nixpkgs.nixlore.dev>
References: <375930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375930#issuecomment-2611483011
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a few test failures when trying to build `julia-bin-1.11.3` on x86_64-linux:

* `LinearAlgebra/generic`
* `compiler/EscapeAnalysis/EscapeAnalysis`
* `sorting`

Full logs here: https://gist.github.com/thomasjm/95efbf30156c5fa8b424a9d2cc0288a2

(Sorry tried to remove ANSI colors but can't figure out how to get `nix log` output without color)
