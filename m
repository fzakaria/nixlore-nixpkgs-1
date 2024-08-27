From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix segfault on cleanup
Date: Tue, 27 Aug 2024 14:50:36 +0000
Message-ID: <337473.c2312784350@nixpkgs.nixlore.dev>
In-Reply-To: <337473@nixpkgs.nixlore.dev>
References: <337473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337473#issuecomment-2312784350
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, GNU patch source code is hosted on GNU Savannah and we have `fetchFromSavannah` function that fetches the tarball. But it doesn’t look like either `fetchFromSavannah` or standalone `gnulib` package are part of the stdenv bootstrap chain right now (at least for stdenv/linux) so I’d expect some problems with that.
