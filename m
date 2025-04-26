From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ghostscript: init at 0.7
Date: Sat, 26 Apr 2025 22:25:04 +0000
Message-ID: <401502.c2832664167@nixpkgs.nixlore.dev>
In-Reply-To: <401502@nixpkgs.nixlore.dev>
References: <401502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401502#issuecomment-2832664167
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a hardcoded `.so` in the dynamic library that's loaded, but it's called `.dylib` on Darwin. 

With this change, it successfully builds on both Darwin systems.
