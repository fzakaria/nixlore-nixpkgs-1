From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclonk: unbreak
Date: Mon, 11 Dec 2023 13:13:32 +0000
Message-ID: <273420.c1850056457@nixpkgs.nixlore.dev>
In-Reply-To: <273420@nixpkgs.nixlore.dev>
References: <273420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273420#issuecomment-1850056457
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This doesn't actually seem to build on aarch64-linux as is though, at least on ofborg (waiting for it to build on my aarch64 machine). I'd be happy to merge it either:
- with aarch64-linux broken and the platforms change not included, leaving an aarch64 fix for later, or
- with a working aarch64-linux build.

I also wonder if we should pull the gcc patches from the upstream PR rather than Debian: https://github.com/openclonk/openclonk/pull/160/files but I have no strong preference here.
