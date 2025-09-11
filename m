From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 11 Sep 2025 13:45:55 +0000
Message-ID: <394444.c3280803639@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3280803639
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve already built and fixed a bunch of packages. This should be able to land in the next cycle. Just getting through system configs etc. and also addressing LLVM 21 things at the same time; will push my work here imminently

Introducing multi‐version packages adds complexity to the derivation and tends to lead to postponing the pain indefinitely, sadly.
