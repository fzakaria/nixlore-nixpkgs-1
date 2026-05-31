From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell binaries with excessive closure sizes on aarch64-darwin
Date: Sun, 31 May 2026 04:25:46 +0000
Message-ID: <318013.c4585696256@nixpkgs.nixlore.dev>
In-Reply-To: <318013@nixpkgs.nixlore.dev>
References: <318013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318013#issuecomment-4585696256
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to fix the remaining packages and add back the usage of `justStaticExecutables`.

I just made a PR for reducing closure size for hadolint. Once that PR gets approved, I can start working on the other packages
