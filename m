From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.openusd: Initial support for x86_64 darwin
Date: Fri, 23 Feb 2024 09:03:31 +0000
Message-ID: <290746.r1897643452@nixpkgs.nixlore.dev>
In-Reply-To: <290746@nixpkgs.nixlore.dev>
References: <290746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290746#pullrequestreview-1897643452
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit surprised by the commit message. It's not really limited to python311, right, so my intuition would be to make it `python3.pkgs.openusd` or `python3Packages.openusd`, but it seems to be common practice here, so I don't think it matters.

So besides the comment about `stdenv`, this looks good to me!
