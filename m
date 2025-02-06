From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.2.1 -> 11.3
Date: Thu, 06 Feb 2025 23:48:46 +0000
Message-ID: <379937.c2641368488@nixpkgs.nixlore.dev>
In-Reply-To: <379937@nixpkgs.nixlore.dev>
References: <379937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379937#issuecomment-2641368488
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The failed builds in each nixpkgs-review comment are expected: ghidra currently doesn't compile on aarch64-darwin due to https://github.com/NixOS/nixpkgs/issues/370662, and ghidraninja-ghidra-scripts currently doesn't compile due to the update of python3Packages.cstruct to 6.0. There are no new breakages.)
