From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sun, 04 May 2025 12:14:31 +0000
Message-ID: <401492.c2849184237@nixpkgs.nixlore.dev>
In-Reply-To: <401492@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#issuecomment-2849184237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more Con:
- The attributes added with `inherit (...) ...;` are not sorted by their attribute name, but by "inherit".

So the sorting is still a bit inconsistent in the end.
