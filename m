From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: patch like gcc to mangle store path output by __FILE__
Date: Sun, 13 Jul 2025 15:36:30 +0000
Message-ID: <424844.c3067117371@nixpkgs.nixlore.dev>
In-Reply-To: <424844@nixpkgs.nixlore.dev>
References: <424844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424844#issuecomment-3067117371
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I also think that it should be fine to just use the nuked `e` paths for macros, rather than doing the invertible mapping that can trip up on some hashes anyway, since I don’t think getting exact paths for `__FILE__` is very valuable and it’s okay for debug info to be completely unmangled. So the logic should be very simple to do in the hook, I think.)
