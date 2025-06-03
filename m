From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 03 Jun 2025 22:39:20 +0000
Message-ID: <395169.c2937493668@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2937493668
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@what-the-functor I mean, can you show me your derivation output for just `libarchive`?

I set `doCheck = false;` for libarchive, just to test, and now I have an Emacs 30.1 with native compilation enabled. I'd really like to understand why I see this error in a virgin installation, but you do not...
