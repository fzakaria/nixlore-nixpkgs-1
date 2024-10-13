From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre2: man pages like `pcre2syntax` are not installed
Date: Sun, 13 Oct 2024 03:21:29 +0000
Message-ID: <348167.c2408802763@nixpkgs.nixlore.dev>
In-Reply-To: <348167@nixpkgs.nixlore.dev>
References: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167#issuecomment-2408802763
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Some* manpages are installed correctly, e.g. `pcre2test` (which is a man page for a *binary* in the pcre2 package). However, the docs for the *library* (e.g. `pcre2syntax`) are not installed.

I believe, therefore, that this is a nixpkgs issue, as I believe the nixpkgs package defines which man pages are part of the package.
