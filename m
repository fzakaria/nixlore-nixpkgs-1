From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfaketime: 0.9.10 -> 0.9.11
Date: Mon, 02 Jun 2025 05:47:31 +0000
Message-ID: <412913.c2928907949@nixpkgs.nixlore.dev>
In-Reply-To: <412913@nixpkgs.nixlore.dev>
References: <412913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412913#issuecomment-2928907949
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this also seems to fix `pkgsi686Linux.libfaketime`'s check failure (which causes `quartus-prime-lite` to not build).

Yes it does! Thanks for letting me know. (To be clear, this PR implicitly fixes building quartus-prime-lite.)
