From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Wed, 09 Apr 2025 05:34:51 +0000
Message-ID: <384708.c2788328726@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2788328726
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof I was able to figure this out—I applied the patch to pydantic-core in a way that doesn't affect other packages, and it resolved the issue. I'm still not sure why this only affects these two packages, though, since other packages also use wheel but aren't impacted by the non-deterministic ordering. 🤔
