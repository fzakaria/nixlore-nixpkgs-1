From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix segfault on cleanup
Date: Tue, 27 Aug 2024 14:45:47 +0000
Message-ID: <337473.c2312772471@nixpkgs.nixlore.dev>
In-Reply-To: <337473@nixpkgs.nixlore.dev>
References: <337473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337473#issuecomment-2312772471
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, good point; we may have to at least use a cgit tarball to avoid bringing Git into the bootstrap too early? Looks like I might learn something here too 😅
