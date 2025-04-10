From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Thu, 10 Apr 2025 12:12:30 +0000
Message-ID: <397290.c2792537558@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#issuecomment-2792537558
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof since this issue affects other packages, I don't this change should be in this pr right? it should be on the maturin package itself.

Also I don't think I'm applying this patch the right way and it looks like the build system is deceiving me just like when I patched the python setuptools wheel. If you notice I commented out the sort commands in the patch but somehow this ends up building with no differences.
