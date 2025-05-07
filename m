From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baudline: fix source url 404
Date: Wed, 07 May 2025 17:45:43 +0000
Message-ID: <404933.c2859587462@nixpkgs.nixlore.dev>
In-Reply-To: <404933@nixpkgs.nixlore.dev>
References: <404933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404933#issuecomment-2859587462
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the PR!

* > Interestingly the hash has changed, is this due to tars or the internet archives being non-deterministic, or had the baudline devs changed the file without incrementing the version number?

I'd like to see that info also in the git commit message.

* Git commit messages should be wrapped at 72 chars, and the "body" should be full sentences (i.e. end them with a period/dot).

* The source hashes look like the SRI format, without the `sha256-` prefix. Either modernize to `hash = "sha256-..."` or convert to old style `sha256 = "base32hash"` with `nix-hash --to-base32 --type sha256 sha256-RG8QPSXHo2qfOEn6eWWTh0ilg44tI1KyjXFm+SYnKKM=`.
