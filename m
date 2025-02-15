From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.cffi: remove unnecessary Darwin patch (attempt 2)
Date: Sat, 15 Feb 2025 22:41:44 +0000
Message-ID: <382404.c2661134072@nixpkgs.nixlore.dev>
In-Reply-To: <382404@nixpkgs.nixlore.dev>
References: <382404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382404#issuecomment-2661134072
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the commit to build `libffi-trampolines.dylib` using an unwrapped `clang`. It doesn’t seem to matter.

I also checked the segments on the `libffi-trampolines.dylib` shipped with macOS 12.6, which predates ld-prime. It has the same ones that ld64 produces in this derivation.
